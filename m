Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315120;
	b=ESdNi5RYC3GJRZrIkJD+98jSYcQ5QoOUChjkp6o6jDzAEfA2BHyhSnjl2WQOD5gQU/nw
	 Lqo/FULcv69OFtfo/inf8So00lXStVUlKM1NUmd1LztqpnvLvKTB6H6F5Xg8w/TiSb14x
	 RgVZUN6/0tsnnGuqQp1dbQL6w3FbHRzxY3rLXeEvHetBnU432YyiCVhOEnjJPhV2JVtSk
	 k7gdCs/klSPpVaNhRJXe4GA75UtMEFV1++SymE3YzRr8MM1z0I7Zb7Iamk6MsKkObX44Z
	 MfmFmqdM8PY+uRz5WztR2Lx67WAQtGDVSFDDaizc/yZ+WkqZ2P6YOHeX/fSI2urNpTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PagSbymIOpQiaK6ZtYTpUNmODuTITAm4zddzWFErfuI=;
	b=kU0cm6H09wpyRNjgzJeoEJty5U2r0uRlS8M4z8RQh5uxD+CJi+khqEz+wSveLjdAHBJ4
	 9BARvMMk9UL5w84+RvgpNjJiajHTdqcksLLj/tPCpAR4bFbNMSdiFU7MYHYOQfJXVAbP6
	 2KmGNtaiS7RobN0OWR7NkYJCWrPSce1Rr5ECB9vl+WwKPtPQihnBXXTZU/gJLpTcISeOF
	 Pw+1Y04UhJv/KKYdIaUpC5irychqJJubfLdOxnxcebCRYfKMRKhFlGJYC5E7Gkg9cf536
	 7LQfZ0MAu7K9M+/YvtP0PJqn7HFPeLtg6LCdvr9jJgE/xvPW/yIv7VPKeMMkO7gg+Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtczeHNW;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84C2606A336
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 16:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C84C2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtczeHNW
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso147597195e9.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 08:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315118; x=1796919918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PagSbymIOpQiaK6ZtYTpUNmODuTITAm4zddzWFErfuI=;
        b=QtczeHNWTKrmQUob5DHL2QsAfet22orA6Lwp+8Sx+1T/NqnhLZruA9wrSfEtHhiTl9
         SVLF7DA04o5stIdENBlFoTR+puNBZx6l2yeCTqvLkIBFF/+f0JR+DN32Py3hbUs8yg7T
         /5g27OkOPBEFtfDcoY9OWg/GOZKrIhqit6gNHDRaYdD1B4mhWVF/D8TxdzXldLy6rV3d
         V2itsR0Uy60gJX82u84JaiSNDRtsP04ymTIZ+W7XDbN8Sgv5qddWy6vp6oW6AOGfiNus
         jK5gUAJF7C5L/nOnFbtrQTFNPe8begq0KjI7GF0N05kd+LaqMFtjOg7w03Nbh67KsNuf
         N+7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315118; x=1796919918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PagSbymIOpQiaK6ZtYTpUNmODuTITAm4zddzWFErfuI=;
        b=G4w7Kp5zaXRBzFudTpa7raNjsyM9XiFXVeLDhNEljhCdSZLBhDiTnTSzwdc3mkA2h1
         5SbYeNud2Blb5VWa3BPTI6mKBRzNrKf1T4oN2ijnB5VAv+Thy+frhQ7cnJuQbFEuGeH3
         SaZ0+1o1IIURm8troA1nP6xcYgzRfNBfy3lJeFuTM5XphM7rfPRo84oPUuIcDFEpa7T8
         P+m2dLV6jNFcWwHXFNatcJoDdLNV5Gt5ez85HYSbre9k8XblNxAUIx8pMmIVhZOQZQSr
         +V2UEZKEwiLDWTcOYgpbexN+BS7Q/Ny/r00dQUAnB/QEDHUF9gXQojWnC/BbbuKMDHTK
         v6xQ==
X-Forwarded-Encrypted: i=1; AL+hErHDOCWEC9FpOKN1UfpE6IjuQ1d7UMaCROUW0NuSkn5F+u/AmuZwphqMNbhvg+Md8Ckev1At6E6EKhG1Ag==@vger.kernel.org
X-Gm-Message-State: APuU4Z/4qCbQGUNJwy5IZ71U6vTt15Dlp8WOHcx6V9++ArVK6bWwhK0V
	jZCbFrAvpZX0U2UMjQ/JpMjdjpbJg6Ky9qpBHgKh96sYe+RjIx/q+o+l
X-Gm-Gg: AZFdTZdRzRQeO66tCkaUFi6Hu9Be2PsTMj88blSUO6qy0/BOVzow6ttZuebhQilV/1T
	mWLBp3S4HlzMrPCllbkhBY646Dz2aj3bHmGrCTCOBWDZ4K+i0ePviKs5QmCFfEGRLHPUApQOqQM
	oL1or9D7x0SA1XyIDHEQtd31m0S3kIcAYLkOtHmtXQUQxw9KVijEXyqwLpbNl99JLN/MdBC5Abg
	Rv35b56vUAqU6HOEp3kOvtAm5Yy+Tu5UzKlmWupess1ceoewLiK43mgqxESbcOY2ocF4ueYX2mG
	OGvlEyEG79hUKD3ZI2phrmfhH3K4pZ/u5Q8SYcXATQnz/DmJdviFmzqjqSuziDX1qrLBLrMhnZk
	p44sb7vH8tl+JRy2Pw5MjRPVIqH6VSGUrsc+yWVvhQXj1EeXoijlx6EriXAgy01pPyY8aW21qrR
	dgteeZJlwMOHIWtXHJ31dJ/sn894O1va6KxnQ/jR01Y6sYlvqU6gJGbb0o4cXxcRuDv8glrCdLn
	2rB33nQEc766CIjVgOEbhMC6R57wOA57UafmOUY8u3AS6PMtKgo6zMp9L1vX78OV11vWTNz7gFR
	Us7FBNPbZVABKZan0NTi
X-Received: by 2002:a05:600c:83c3:b0:4a1:7e77:c382 with SMTP id 5b1f17b1804b1-4bb8880ad68mr869836965e9.5.1796315117969;
        Thu, 03 Dec 2026 08:25:17 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm88666695e9.5.2026.12.03.08.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:25:17 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH 1/7] ASoC: dt-bindings: nau8810: Add MCLK clock
Date: Thu,  3 Dec 2026 17:25:15 +0100
Message-ID: <20261203162515.2867030-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-247808@kernel.org>
References: 
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Should compatible and reg come before #sound-dai-cells in this example
> node?

Yes, v2 lists compatible and reg first.

Mehmet
