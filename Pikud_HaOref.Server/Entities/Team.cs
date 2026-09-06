using System.Runtime.Serialization;

namespace PikudHaOref.Server
{
    [DataContract]
    public class Team
    {
        [DataMember]
        public int TeamId { get; set; }
        [DataMember]
        public string Department { get; set; }
        [DataMember]
        public bool Availability { get; set; }
        [DataMember]
        public int Eta { get; set; }
        [DataMember]
        public string Maintenance { get; set; }
        [DataMember]
        public string Location { get; set; }
        [DataMember]
        public int Mission { get; set; }
        [DataMember]
        public int ResourcesAssigned { get; set; }
    }
}
