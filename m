Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001624;
	b=vFORKEa/LwpOzxEeHeT4Kywz7IB93af9Xwc53bOvgz+Q5H39FtxoF74NNBgRcm7HsejQ
	 G4dbIunxBM+SkQiB097YWhBzGNdSWot2VtaI0VgaWg+h92GGx0GnbVs9DqWASs6QIBckj
	 D5QY1YFbwQd4SKWYqmDxpSsGxNLW7xFDu43YvE7mQvrABZ8SIKeOgRlUQLt015oe4PoKy
	 aZl3W7z5lPzH1qjoe9ZMohxd04brhsKHlKhzfHKiVN3CpOii+2PCEbJqdsQHe9P4PYG5+
	 yN1Y663fips0EfMaOIeVZdslrfidCoqdWf2JeKVIA1ohln3ZRMat1XH69T8dXv0o1zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7YWcmZZMPUpVFSn5LkuQemPfGGdx5AItvutnCkR2t9s=;
	b=xeV/O37KJgnCa3gpb5Oy9AgzV3UYtO/v+ik5OXOP5QyM95Kpm2QZlLgOU7WnykjRIJ/h
	 Dgfse8ENkYfMVujc5ngUa/dZa9emtWMr01+4mU+BKdjB+ng2ric/UhxpFLY3Y0pk4IbEa
	 2LRww7VoDJvKGLEBAjaTlDOhK/CKxbs8EidfWp9N/NGsjV2T7HCvXsB7aWTs5QOzxDxUZ
	 eX+BKjtIjf4s8JXHUPkN5BIED62E2Qo0ywQfelnC0rMM0uA856NtvaX0uFu0bjY4iF3NN
	 5L0avZHsR4Xo/sDFhYP/hJKEo6aeZnAEMb1W99Na3OfCb/RbcKiME6RlmReT6LR1nMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhpesQ2R;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A2A606A329
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 01:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13A2A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhpesQ2R
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso7644406f8f.1
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 17:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001622; x=1796606422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7YWcmZZMPUpVFSn5LkuQemPfGGdx5AItvutnCkR2t9s=;
        b=uhpesQ2RsjrrGoyf/csbC6QHOpF4JL/xSgwkQAvJkGXUe/dQolhYGH7/VXWAiTBu0Z
         xO38OxQJBEPU4uKp2sD+hsGa+CkzPYXRgGzWmUuaIC6lEyAFZo6jFmVqwkVqhi/j9XA+
         LFdWaleXDzj+fbdE7tPXpIjxuK6uv3bPTNJ606+HqZ95bD4mWCHm+n8SZwKeJ8r4MYfJ
         g/HziakYQKHqUaLXQ7eUMzTYJ0GihO+YdYFHj6ny50EVRc3EWATUdqeD1tYsqsiaiGg5
         oKjNkCGZOs6fUV6QE/rZn9HvKzYALxfuz3BuO6fO4Wx/pkahpry0x60PijJwJr17gytr
         iMTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001622; x=1796606422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7YWcmZZMPUpVFSn5LkuQemPfGGdx5AItvutnCkR2t9s=;
        b=ZKnRQM0jY0dcWLAXI/8m2Y8J8sNDveuAp5o/gMyMewIgmoMjYdQpC3DAO4u2FjvZGV
         AIR/vdJUN1PCJmGwwbzZyGoYj7pc4iLqwAg0Oyqdtv2xMN1ZNVrFlPvAbaSx0w6xmfW3
         vsdjSGMdl8Rf7NM7LxZG6QtcUHqFsERFyceCTg1Ul+5ktqbRRsyRVOv/+Y6N1gpAUyNi
         0Nst8GxKnCR0rmKoDHM6iIAWR3NZZRgp9ecRc4Mhpyw8MHm3jnqmtLrVV3zuQ4FA7ghd
         bMgjS9AGhxRrkozUnW/uTfVuI94A/+OKV/dE1XbMNaaiona4gI3mLKSZsrpJbKxpl3zs
         eTPQ==
X-Forwarded-Encrypted: i=1; AL+hErGZmmj+0xgByoHe5eeEYFeiIDkqxyRsJdsvjYN9epECXRJdhQ1N08WzcpciQvuPxQb/g95zgTF5sio2CQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8yB30nY6RMatpytzgHnC1AbFLnWKqOo/XUdAWhyvKUcQZR5fwZ
	NBUEI72pZdyZSUuTP6sZnY8gE5sOD+aycOaxj1DokzIWsXB81ErWqzk=
X-Gm-Gg: AZFdTZcjOMDjcx26TeftLQxh4SQOc++/4J023/sZc/5s5fDfm08LFY/UbcblKnYSwiL
	Kddu39qy/m7hcS+sgTo3IKL4nLhRXDrkTZjScFtK5OSnnZwYASem5FRf19p1m3AsNNzW/reze48
	/5d+AGRcxtJvg9yAt2Hl/EVWS+AA6qmspesPJgnrNgTAurRSN+x2wXHPrtuXVc5DpD/kJBEZc+S
	gETFAKf9Djih517e/upltKrDpHG3OncPHJjzD4o5uZsaHScZOf8BRBkCpda1zL5xV/68YubFrTD
	HQSjECY6/GEQZpASUlIAYiaDDCY2DrX0DkupJBuac0spdnnJunXpLc8raB8qj5v+ssSeB8jedmW
	YNbmRcscCMX4CqqPHtXpmKfH8ChME5/DU8WQDoCUHxtMCDaCAbOehUS9ueNon///vH1rkBzDTGc
	yww0KRjIO9MUnc+JWfx+baOFTrvlI6y3kC3lI8hQ/QN15jZSVWwX2bC1mh7fKMoJ2Ose26X6uX0
	11SkqhYdXF0nVQDxohzhoB4gZt2azrh4YNykS1RTKo15dV+FcQJix91diAbHhKlvDGDhIPF/o6i
	UX43Ut/kdlCwK6yoZpH+yMUZLt7y44nnzWxJ+dcqWj+UOygvgXXFT7F1XQM/ONZd0bTGPZ1jIps
	bYFuDYXFxYNr4t7vz+ziT
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bb88804c5fmr792383795e9.11.1796001622384;
        Sun, 29 Nov 2026 17:20:22 -0800 (PST)
Received: from h7015t.. ([193.207.232.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm860513975e9.1.2026.11.29.17.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:20:22 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 1/3] ASoC: dt-bindings: qcom,sm8250: add arduino,monza-sndcard compatible
Date: Mon, 30 Nov 2026 02:20:12 +0100
Message-Id: <20261130012014.181326-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
References: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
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

Arduino VENTUNO Q (Monza) uses a board-specific MAX98091 analog audio
topology that should not be tied to the generic "qcom,qcs8275-sndcard"
compatible shared by other QCS8275 boards such as Monaco EVK.

Add "arduino,monza-sndcard" with "qcom,qcs8275-sndcard" as fallback so
the Monza sound card can match its own board configuration while keeping
forward and backward Device Tree compatibility.

Fixes: 4ba2678ad03e ("ASoC: qcom: sc8280xp: add monaco/monza controls for qcs8275")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 Documentation/devicetree/bindings/sound/qcom,sm8250.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
index e2e3fc99e6d9..dadefd41ae8b 100644
--- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
@@ -16,6 +16,9 @@ description:
 properties:
   compatible:
     oneOf:
+      - items:
+          - const: arduino,monza-sndcard
+          - const: qcom,qcs8275-sndcard
       - items:
           - enum:
               - lenovo,yoga-c630-sndcard
-- 
2.34.1

