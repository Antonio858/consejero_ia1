import os


MAX_SEQ_LEN = int(os.getenv("MAX_SEQ_LEN", "100"))
NUM_WORDS = int(os.getenv("NUM_WORDS", "20000"))
EMBED_DIM = int(os.getenv("EMBED_DIM", "100"))


ARTIFACTS_DIR = os.getenv("ARTIFACTS_DIR", "artifacts")
MODELS_DIR = os.getenv("MODELS_DIR", "models")


TOKENIZER_PATH = os.path.join(ARTIFACTS_DIR, "tokenizer.pkl")
LABELS_PATH = os.path.join(ARTIFACTS_DIR, "etiquetas.pkl")
EMB_MATRIX_PATH= os.path.join(ARTIFACTS_DIR, "embedding_matrix.npz")
MODEL_PATH = os.path.join(MODELS_DIR, "modelo.h5")
GLOVE_PATH = os.getenv("GLOVE_PATH", "./glove/glove.6B.100d.txt")