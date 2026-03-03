// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TrustFund {

    enum State {
        Fundraising,
        Active,
        Failed,
        Completed
    }

    event CampaignCreated(uint256 campaignID, address owner, uint256 goal, uint256 deadline);
    event DonationReceived(uint256 campaignID, address donor, uint256 amount);
    event FundsLocked(uint256 campaignID, uint256 totalRaised);
    event PayoutApproved(uint256 campaignID, uint256 milestone, uint256 amount);
    event ProofSubmitted(uint256 campaignID, uint256 milestone, string proofHash);
    event ProofDisputed(uint256 campaignID, uint256 milestone, address disputer);
    event RefundClaimed(uint256 campaignID, address donor, uint256 amount);

    struct Milestone {
        uint256 payoutPercentage;
        string proofHash;
        bool paid;
        bool proofSubmitted;
        uint256 reviewDeadline;
        bool isDisputed;
    }

    struct Campaign {
        address payable owner;
        string title;
        string story;
        string imageHash;
        string contactInfo;
        uint256 goal;
        uint256 totalRaised;
        uint256 deadline;
        State currentState;
        uint256 milestoneCount;
        uint256 currentMilestone;
        mapping(uint256 => Milestone) milestones;
    }

    mapping(uint256 => Campaign) private campaigns;
    uint256 private campaignCounter;

    mapping(uint256 => mapping(address => uint256)) public contributions;
    uint256 public reviewPeriodDuration = 10 seconds;

    /* ---------------------------------------------------- */
    /*                   WRITE FUNCTIONS                   */
    /* ---------------------------------------------------- */

    function createCampaign(
        string memory _title,
        string memory _story,
        string memory _imageHash,
        string memory _contactInfo,
        uint256 _goal,
        uint256 _fundingDurationInSeconds
    ) external returns (uint256) {
        require(_goal > 0, "Goal must be > 0");
        require(_fundingDurationInSeconds > 0, "Duration must be > 0");
        require(bytes(_title).length > 0, "Title required");
        require(bytes(_story).length > 0, "Story required");
        require(bytes(_contactInfo).length > 0, "Contact required");

        Campaign storage c = campaigns[campaignCounter];

        c.owner = payable(msg.sender);
        c.title = _title;
        c.story = _story;
        c.imageHash = _imageHash;
        c.contactInfo = _contactInfo;
        c.goal = _goal;
        c.deadline = block.timestamp + _fundingDurationInSeconds;
        c.currentState = State.Fundraising;
        c.currentMilestone = 1;
        c.milestoneCount = 4;

        for (uint256 i = 1; i <= 4; i++) {
            c.milestones[i].payoutPercentage = 25;
        }

        emit CampaignCreated(campaignCounter, msg.sender, _goal, c.deadline);
        campaignCounter++;
        return campaignCounter - 1;
    }

    function donate(uint256 _id) external payable {
        Campaign storage c = campaigns[_id];
        require(c.currentState == State.Fundraising, "Not fundraising");
        require(block.timestamp < c.deadline, "Deadline passed");
        require(msg.value > 0, "Zero donation");

        contributions[_id][msg.sender] += msg.value;
        c.totalRaised += msg.value;

        emit DonationReceived(_id, msg.sender, msg.value);
    }

    /* ---------------------------------------------------- */
    /*                 READ (VIEW) FUNCTIONS                */
    /* ---------------------------------------------------- */

    function getCampaignCount() external view returns (uint256) {
        return campaignCounter;
    }

    function getCampaignBasic(uint256 _id)
        external
        view
        returns (
            address owner,
            string memory title,
            string memory story,
            string memory imageHash,
            string memory contactInfo,
            uint256 goal,
            uint256 totalRaised,
            uint256 deadline,
            State state,
            uint256 currentMilestone,
            uint256 milestoneCount
        )
    {
        Campaign storage c = campaigns[_id];
        return (
            c.owner,
            c.title,
            c.story,
            c.imageHash,
            c.contactInfo,
            c.goal,
            c.totalRaised,
            c.deadline,
            c.currentState,
            c.currentMilestone,
            c.milestoneCount
        );
    }

    function getMilestoneStatus(uint256 _id, uint256 _milestone)
        external
        view
        returns (
            uint256 payoutPercentage,
            bool paid,
            bool proofSubmitted,
            bool isDisputed,
            uint256 reviewDeadline,
            string memory proofHash
        )
    {
        Milestone storage m = campaigns[_id].milestones[_milestone];
        return (
            m.payoutPercentage,
            m.paid,
            m.proofSubmitted,
            m.isDisputed,
            m.reviewDeadline,
            m.proofHash
        );
    }
}
