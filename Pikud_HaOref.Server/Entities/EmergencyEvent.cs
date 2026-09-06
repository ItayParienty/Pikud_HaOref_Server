using System;
using System.Runtime.Serialization;

namespace PikudHaOref.Server
{
    [DataContract]
    public class EmergencyEvent
    {
        [DataMember]
        public int EventId { get; set; }
        [DataMember]
        public string EventName { get; set; }
        [DataMember]
        public DateTime StartDate { get; set; }
        [DataMember]
        public DateTime EndDate { get; set; }
        [DataMember]
        public string Location { get; set; }
        [DataMember]
        public bool InProgress { get; set; }
        [DataMember]
        public string Description { get; set; }
    }
}
