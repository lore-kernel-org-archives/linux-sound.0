Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790135;
	b=FQawiEWOlgMXlUF2Z9BSMw/aWch/W9kWSMC/mWcNyAM6uTuyTsASPwifE2VP88QCPtWx
	 aCJULI0iEPZKmc5Ty8ECnSMqC5XMa+nvuSIZVjpX0sh3eBEgm2HZhFJMxvZ1Z44aiwaD0
	 ppBgrpnPpkeR0QwGjV5zz/c49pROYHeFK21AZVnZbg44iONU+9vswMbCK3mtB3nIxatkk
	 W7O+RplTxHVbfXCxoJ7BgQ5coxq9TPAK2M+vYm5YHRblRWPJu9h3h9I1I2IAbJlfDPQoj
	 AWUbg0N7UAWAjzwa8Z4F6e9lunPHsLmhtggUfgG1puQaw2CNB+8Pkmjyjo5pOIbgf8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dIj3m+TbSFc0Gvlp+LMmezXkN06M1qv17CpEpsxu4j8=;
	b=5XsmQZHwnkQasG9Jnnu53J2tCscjiTPHEV+XJsyecGO+0clQObo4LbAgQv1X7mAIXJw8
	 hZHBK5nY/hQodWytqIGz+3Sql9cLjbp5LaARMQIEOd5jAYr1NfbI6kgngoaWaRmQ9j427
	 +fKKZHVS4nFu2M122EJELa5frKpJfyg0PN/CjfuHWiA43bLiZVpzQX5UtS0GV99j8bITy
	 kR3qO/C7bX/qwADB8VP5oTMj6xnjAXSGmqozGTGGPdaQYdnf+sLM1pywrt2N3e+DSZY54
	 4BCQxb7KM6bZrZ2VNCqezgUd5AYuINw/B2y9ZN2jxSIKUWJObR9xUCiciXK6biTV4vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkrdwMZ5;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3765606A31A
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 18:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3765606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkrdwMZ5
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38abd922fc3so307240eec.0
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 10:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790134; x=1798394934; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dIj3m+TbSFc0Gvlp+LMmezXkN06M1qv17CpEpsxu4j8=;
        b=DkrdwMZ5secl3FcgyH+sMGA3jeP1yuEhkPBlW2EFV2FQ5eNVypRjetJoz7SYMVjwc4
         kxTLSTs//058Mmhb8jRzJUEKzwYYyhtCpfljIg/Uj/5tMXS6yX3R4zryGEhO6ftbQU+z
         yP9ijnueVIK6YsUKfln1trnkRmW6MFgmPPLyzsuyHbWuFDOCY64KAOsZ0lSnpd9Bn+KP
         rHOI8uDTPs62PiZYjd4h0EMr2u5kB0ChT6UzQme/sYbY7qpw7WXraaZgGZIDNDxXuokW
         Hnd4svEB8fKkceNca5gnflotg9u4a/WplAWYBTL/3fckKBthl7/iMohpdYiPW1BytA+5
         b8NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790134; x=1798394934;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dIj3m+TbSFc0Gvlp+LMmezXkN06M1qv17CpEpsxu4j8=;
        b=jTX+VGTPpOlp4r7/Ph2ycFTphp2Lp20dwJ4V8BWDOnxmut7L2wXVCVPVQAEExYeqxZ
         /UL6iGYftnLk/xHu4+bdeL8wSOvHHgUV8m1W/hYG1pbiQYOn6vHxZ9XQg27FSQ2USnLp
         6uBh4EfEEK5ootv0wqx41yxv2oXzHP0zf8AlasdNRlFb2G0+sef5TGYOA6tIS6iddva5
         lZIoLBiDeGDQIhf9h/27buyYGWG9+1W4tSLXvdOcRZrM6+NJPcKmXepLdz+odA8xOjsD
         cKM3mX4iyn3za5gcgkCpjK+tKSB3SYoRpY0a+sQgzVJtZng90m4OnZGwkRzam5l+JV7J
         PoFA==
X-Forwarded-Encrypted: i=1; AL+hErEeL4/sLhKf3jF4NViFRWVLWRvz9KsYjXFsk2YTT8tzxhbQVBU9J4Pnc7D6U8V5F0SClpU1Aue5+XAjnw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFDGuGqgrhp3Tg8xB8siGrXpBFKmiMasvhpQmgBrTiK/d/CwT6F
	27CqN6mD/P6Ik7kT57Ek9TQEL9vTJWyOzf9/siAYxto2ZHI43/O6CFDc
X-Gm-Gg: AZFdTZeoPzL6SN8ZuZZJT6qz7eCH1uMRAZUUwHKY+rH2PkNFCBox0iXdVJLdSbduQll
	nXcyltxrhwdjIvb8nW16aLYAT88wsyPZykCsVLM7uZrUpGjhhrk+rQECU7/Q1PAj6KqABIfe+Yg
	52QAMAN6JSIyaFhph2RTegL/gAkZw8Ln5gaf/Plon9AkKz8VPNnbh8MvLP0WYfNx317RUeBDdl/
	Yu7rmR2+rX2ks02UVhoQ9dm6zxqiDIuB8YWnvymn8tCb5aREbjqIOn/FVERH3CVHXKT+7n48NYV
	J2k2i/cmOOfCug6+sVn1MoKZKCQjwjHuPFo2xZp7puyXB5VM+6G5faDbFnPOHgx5s4rMyl0wxnO
	Mp/u4mxjSmCdMOWH2SErq6Sf3GyrCVGpkeLRn+DN2EsN5Z8QUak7gUBMYCqM+5OvAXVfFOvuRWj
	1TYOpwSwDvwN5AC2D5CkqbhXL/YAmuAPUBzaPyFmmOMsMMSKGZfA1gKuNY4xpvjEPfx6SB2JKZL
	O2jvvlJO07vgxuM24vP+BYWCTPbyNlZ4gCZVewDCbuC7MIYAccaMlFrF3bzsr1NdrOYxo+nQ6z4
	Jyj4u9uxVhi9p+XqwDmYib295rPXFtDiwQhz0bTQrjR2BXfDMz0FhK8quzN8
X-Received: by 2002:a05:7300:30d2:b0:389:abd8:9f87 with SMTP id 5a478bee46e88-38a9a362fb1mr6327663eec.29.1797790134057;
        Sun, 20 Dec 2026 10:08:54 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm17417686eec.19.2026.12.20.10.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:08:53 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Sun, 20 Dec 2026 15:08:40 -0300
Subject: [PATCH v2 2/2] arm64: dts: qcom: sdm630: Add the SLIMbus
 controller
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-sdm630-slimbus-v2-2-66f04d7a98c5@gmail.com>
References: <20261220-sdm630-slimbus-v2-0-66f04d7a98c5@gmail.com>
In-Reply-To: <20261220-sdm630-slimbus-v2-0-66f04d7a98c5@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797790122; l=1389;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=MsaG58wV1f9cQZS/2AMq2Lt+NKPwdVh6zY/fnSevbKw=;
 b=9zCwFc8wXtN+RZ4GoNdcn2IoOh3r19IlPzgUa2SLo6JPNBcrIDZWO9dowVzUAd8tG+atqvqBH
 1FyWlrJhUbwC/vrnCCZTvY0fWwZzSbD/q5K7QpfKM6caKosoPuvIAX3
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

Describe the SLIMbus controller of the audio subsystem, managed by the
ADSP, and the BAM that carries its messages, both disabled.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 327a8049f707..f2ea66f0c214 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -2397,6 +2397,32 @@ dmic2-data-pins {
 			};
 		};
 
+		slimbam: dma-controller@15184000 {
+			compatible = "qcom,bam-v1.7.0";
+			reg = <0x15184000 0x2a000>;
+			interrupts = <GIC_SPI 164 IRQ_TYPE_LEVEL_HIGH>;
+			#dma-cells = <1>;
+			num-channels = <23>;
+			qcom,controlled-remotely;
+			qcom,ee = <1>;
+			qcom,num-ees = <4>;
+
+			status = "disabled";
+		};
+
+		slim_ngd: slim-ngd@151c0000 {
+			compatible = "qcom,sdm630-slim-ngd",
+				     "qcom,slim-ngd-v1.5.0";
+			reg = <0x151c0000 0x2c000>;
+			interrupts = <GIC_SPI 163 IRQ_TYPE_LEVEL_HIGH>;
+			dmas = <&slimbam 3>, <&slimbam 4>;
+			dma-names = "rx", "tx";
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+		};
+
 		adsp_pil: remoteproc@15700000 {
 			compatible = "qcom,sdm660-adsp-pas";
 			reg = <0x15700000 0x4040>;

-- 
2.56.1

