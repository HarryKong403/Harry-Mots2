from flask import Flask, jsonify
# Import your OpenBCI library here

app = Flask(__name__)

def connect_to_openbci():
    pass

@app.route('/api/start', methods=['GET'])
def start_streaming():
    return jsonify({'status': 'streaming started'})

@app.route('/api/getData', methods=['GET'])
def get_data():
    data = {"eeg": [0.1, 0.2, 0.3]}
    return jsonify(data)

if __name__ == '__main__':
    connect_to_openbci()
    app.run(debug=True)
