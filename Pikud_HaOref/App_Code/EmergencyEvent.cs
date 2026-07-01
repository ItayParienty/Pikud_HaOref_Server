using System;

namespace Pikud_HaOref
{
    public class EmergencyEvent
    {
        // Private fields
        private int _eventId;
        private string _eventName;
        private DateTime _startDate;
        private DateTime _endDate;
        private string _location;
        private bool _inProgress;
        private string _description;

        // Empty constructor
        public EmergencyEvent() { }

        // Full constructor
        public EmergencyEvent(int eventId, string eventName, DateTime startDate, DateTime endDate,
                              string location, bool inProgress, string description)
        {
            _eventId = eventId;
            _eventName = eventName;
            _startDate = startDate;
            _endDate = endDate;
            _location = location;
            _inProgress = inProgress;
            _description = description;
        }

        // Properties
        public int EventId { get { return _eventId; } set { _eventId = value; } }
        public string EventName { get { return _eventName; } set { _eventName = value; } }
        public DateTime StartDate { get { return _startDate; } set { _startDate = value; } }
        public DateTime EndDate { get { return _endDate; } set { _endDate = value; } }
        public string Location { get { return _location; } set { _location = value; } }
        public bool InProgress { get { return _inProgress; } set { _inProgress = value; } }
        public string Description { get { return _description; } set { _description = value; } }
    }
}
