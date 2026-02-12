// src/Detect.js
import React, { useEffect, useState } from "react";
import { auth } from "./firebase";

const Detect = () => {
  const [user, setUser] = useState(null);

  useEffect(() => {
    const unsubscribe = auth.onAuthStateChanged((currentUser) => {
      setUser(currentUser);
    });
    return () => unsubscribe();
  }, []);

  if (!user) {
    return <h2>Please Login to access detection</h2>;
  }

  return <div>Detection feature goes here...</div>;
};

export default Detect;
