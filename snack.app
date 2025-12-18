import streamlit as st

# ======================
# PAGE CONFIG
# ======================
st.set_page_config(
    page_title="Aril's House Group",
    layout="wide",
)

# ======================
# CUSTOM CSS (STREAMLIT BOLEH)
# ======================
st.markdown("""
<style>
@import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Inter:wght@300;400;500&display=swap');

html, body, [class*="css"] {
    font-family: 'Inter', sans-serif;
}

h1, h2, h3 {
    font-family: 'Playfair Display', serif;
}

.hero {
    background: linear-gradient(
        rgba(0,0,0,0.65),
        rgba(0,0,0,0.65)
    ),
    url("https://images.unsplash.com/photo-1541542684-4c3b3a89b2b6");
    background-size: cover;
    background-position: center;
    padding: 140px 60px;
    text-align: center;
    color: white;
}

.gold {
    color: #b99a52;
}

.section {
    padding: 80px 60px;
}

.card {
    background: white;
    padding: 30px;
    border-radius: 14px;
    box-shadow: 0 20px 40px rgba(0,0,0,0.08);
}

.dark {
    background: #111111;
    color: white;
}

.footer {
    background: #0f0f0f;
    color: #ccc;
    padding: 60px;
}
</style>
""", unsafe_allow_html=True)

# ======================
# HERO
# ======================
st.markdown("""
<div class="hero">
    <h1>Welcome to <span class="gold">Aril’s House Group</span></h1>
    <p>Where taste, elegance, and consistency meet.</p>
</div>
""", unsafe_allow_html=True)

# ======================
# ABOUT
# ======================
st.markdown('<div class="section">', unsafe_allow_html=True)
col1, col2 = st.columns([1, 1.2])

with col1:
    st.image(
        "https://images.unsplash.com/photo-1550966871-3ed3cdb5ed0c",
        use_container_width=True
    )

with col2:
    st.markdown("""
    <h2>About the Group</h2>
    <p>
    For more than a decade, Aril’s House Group has been serving carefully
    crafted dishes with attention to detail, flavor, and presentation.
    </p>
    <p>
    From hearty breakfasts to curated dining experiences, every menu
    reflects our commitment to quality.
    </p>
    """, unsafe_allow_html=True)

st.markdown('</div>', unsafe_allow_html=True)

# ======================
# RESTAURANTS
# ======================
st.markdown('<div class="section" style="background:#f7f4ee;">', unsafe_allow_html=True)
st.markdown("<h2>Our Restaurants</h2>", unsafe_allow_html=True)

r1, r2, r3 = st.columns(3)

with r1:
    st.image("https://images.unsplash.com/photo-1600891963935-c0bff15b8e3a")
    st.markdown("### Aril’s Bistro")
    st.caption("Casual dining with signature comfort dishes")

with r2:
    st.image("https://images.unsplash.com/photo-1544025162-d76694265947")
    st.markdown("### Bonito 47")
    st.caption("Modern curated experience with premium ingredients")

with r3:
    st.image("https://images.unsplash.com/photo-1540189549336-e6e99c3679fe")
    st.markdown("### Bucatini")
    st.caption("Modern Italian cuisine redefined")

st.markdown('</div>', unsafe_allow_html=True)

# ======================
# GALLERY
# ======================
st.markdown('<div class="section">', unsafe_allow_html=True)
st.markdown("<h2>Instagram Gallery</h2>", unsafe_allow_html=True)

g1, g2, g3, g4 = st.columns(4)
imgs = [
    "https://images.unsplash.com/photo-1550966871-3ed3cdb5ed0c",
    "https://images.unsplash.com/photo-1540189549336-e6e99c3679fe",
    "https://images.unsplash.com/photo-1600891963935-c0bff15b8e3a",
    "https://images.unsplash.com/photo-1544025162-d76694265947"
]

for col, img in zip([g1, g2, g3, g4], imgs):
    with col:
        st.image(img, use_container_width=True)

st.markdown('</div>', unsafe_allow_html=True)

# ======================
# CONTACT
# ======================
st.markdown('<div class="section" style="background:#f7f4ee;">', unsafe_allow_html=True)
c1, c2 = st.columns([1, 1])

with c1:
    st.markdown("""
    <h2>Contact Us</h2>
    <p>We would love to hear from you.</p>
    <p><b>Address</b><br>Jl. Contoh Alamat No. 47</p>
    <p><b>Phone</b><br>+62 812-3456-7890</p>
    """, unsafe_allow_html=True)

with c2:
    with st.form("contact"):
        st.text_input("Full Name")
        st.text_input("Email")
        st.text_area("Message")
        st.form_submit_button("Send Message")

st.markdown('</div>', unsafe_allow_html=True)

# ======================
# FOOTER
# ======================
st.markdown("""
<div class="footer">
    <h3>ARIL’S HOUSE</h3>
    <p>A symphony of taste and elegance.</p>
    <p style="font-size:13px;">© 2025 Aril’s House Group</p>
</div>
""", unsafe_allow_html=True)
