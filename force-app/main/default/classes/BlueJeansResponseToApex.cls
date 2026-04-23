public class BlueJeansResponseToApex {
public class Partition {
		public Integer id {get;set;} 
		public String name {get;set;} 

		public Partition(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'id') {
							id = parser.getIntegerValue();
						} else if (text == 'name') {
							name = parser.getText();
						} else {
							System.debug(LoggingLevel.WARN, 'Partition consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public String access_token {get;set;} 
	public Integer expires_in {get;set;} 
	public Scope scope {get;set;} 
	public String refresh_token {get;set;} 

	public BlueJeansResponseToApex(JSONParser parser) {
		while (parser.nextToken() != System.JSONToken.END_OBJECT) {
			if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
				String text = parser.getText();
				if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
					if (text == 'access_token') {
						access_token = parser.getText();
					} else if (text == 'expires_in') {
						expires_in = parser.getIntegerValue();
					} else if (text == 'scope') {
						scope = new Scope(parser);
					} else if (text == 'refresh_token') {
						refresh_token = parser.getText();
					} else {
						System.debug(LoggingLevel.WARN, 'JSON2Apex consuming unrecognized property: '+text);
						consumeObject(parser);
					}
				}
			}
		}
	}
	
	public class Scope {
		public Integer user {get;set;} 
		public String partitionName {get;set;} 
		public Partition partition {get;set;} 
		public List<Capabilities> capabilities {get;set;} 

		public Scope(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'user') {
							user = parser.getIntegerValue();
						} else if (text == 'partitionName') {
							partitionName = parser.getText();
						} else if (text == 'partition') {
							partition = new Partition(parser);
						} else if (text == 'capabilities') {
							capabilities = arrayOfCapabilities(parser);
						} else {
							System.debug(LoggingLevel.WARN, 'Scope consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class Capabilities {

		public Capabilities(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						{
							System.debug(LoggingLevel.WARN, 'Capabilities consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	
	public static BlueJeansResponseToApex parse(String json) {
		System.JSONParser parser = System.JSON.createParser(json);
		return new BlueJeansResponseToApex(parser);
	}
	
	public static void consumeObject(System.JSONParser parser) {
		Integer depth = 0;
		do {
			System.JSONToken curr = parser.getCurrentToken();
			if (curr == System.JSONToken.START_OBJECT || 
				curr == System.JSONToken.START_ARRAY) {
				depth++;
			} else if (curr == System.JSONToken.END_OBJECT ||
				curr == System.JSONToken.END_ARRAY) {
				depth--;
			}
		} while (depth > 0 && parser.nextToken() != null);
	}
	



    private static List<Capabilities> arrayOfCapabilities(System.JSONParser p) {
        List<Capabilities> res = new List<Capabilities>();
        if (p.getCurrentToken() == null) p.nextToken();
        while (p.nextToken() != System.JSONToken.END_ARRAY) {
            res.add(new Capabilities(p));
        }
        return res;
    }

}