Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790127;
	b=ASQ2hIJZSiybaS05SQmQfHJqOsj5SdYneOY70vbPN90aLa+IELWu3Iv5gnX7n7EIBWpi
	 imOYuAYZDRg+On65Fw91TJbCpWEQjm/mSwnimPDcu/fbJExQ1LsKKaRdm8VLVILgPk08s
	 +RsYae0G7PhcNBu5dQCdzxXmOI3bXWgqbQZ4e+XugI87JvQ2dYuNQvK2UYtsK3gkRUaPE
	 V0D3xCMeec7hPk3NKQ8c+2nti+O6+KvoTkD4QhmHJjvUCXaJ0BsmnpCBiPbpUUrV6mfX/
	 5pOg3kj9j0yzOQri2eEufM1Vpw8kqX2M+pOlfKaDmQRRn01srpkTECVC15d24B2JQ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=le44beLBdqIhpYcCcm8xtFzY78ENLcWQVetOFRqI1mI=;
	b=Q1AlHSnCnZ4j4k1AciFN35VaRqjsOGxMbCchnzJSzEQSsVd53eh8l33K610utDxBpOAg
	 OFcvYyB88DWKMsR3hRbIA7EK2QyybE/KMhEnaUE5/tQl8zmiojxedUwE4ygdlyZ8E3oP2
	 uiJ4J3lQBEOym1pySxAeWhoPk/0Tp4wC4bxVEROfwKchB/5WiX+RRVPQdtuJiY0X8ci4X
	 DHBS5COf1OyigrGOmKOfXZajg70t8FCCCtGhPFJmIpLG9SH8hEwnO0T01crmRuT1ujAzO
	 DTzSbosuloHwhlcbtA0cZYVhI5MzR9TmzkI8IPIGMjdozSlq8m4HKda067cMi5vXuDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mV4aCJ6v;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F262606A332
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 18:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F262606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mV4aCJ6v
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38aa699ce1cso1636634eec.1
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 10:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790126; x=1798394926; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=le44beLBdqIhpYcCcm8xtFzY78ENLcWQVetOFRqI1mI=;
        b=mV4aCJ6vNtkOYLwvBpB6BrwUQzFSm9mCce+74RJ9WQqVGGRuVWVevHoCe6J6kDif7n
         g8FhdcNOWruZLOiICgqTmbfKdHXP5ylbCJzZlpFKsh3ZbtrGHCtcnrOoaQee8XmMIdS8
         a3lRq7jQ2ZAt81I+ALY012+VZjQsPfanDdO8Wb0+1QE3pRTVBFOXDHzinR4rTZUJMSst
         RvnFIdYNIJPrMw+8iLc79YZfqQ1m/v/lc7dtuNOYAKwEEyKO4CY31LYFI43bxguXk4wS
         P8MHD4oXMPMAn4Srsk7zqkeUyyKQXsucBwoqnB22IlO6cRS7w7sNA8Q+Bi+NqDZZTxj1
         JSMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790126; x=1798394926;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=le44beLBdqIhpYcCcm8xtFzY78ENLcWQVetOFRqI1mI=;
        b=EZcFdWTaT+wou5Y09KoVdy9jTP2J/ZjeWueSMqOKvEXOzYFE8MKM6RrQuYpft9Mvc4
         kmRkScjZJo0VeVGRKlFnp8O9HJxiGoY3bdA5o9zoCZaWDIMJdEUVARNsK/rYLS+y+LRL
         fdQ2zPuRn/vA3UX0nYIyFOGoAl4Y6MWXSe7UGoutv8l2AslCrFnoPbaNiEUwe0vrrXtV
         AG9P9VGDshUfknwGy7nEep2JSPp3GyjSNP2rLKZDLb1WQ4M4hWXhKIjhys8UARuYKGdh
         aeykMdzenQp9PmnofLBkz1YFJEw/iKmINF0INrOwxFedcAf9I2hXBDcM0VIUKrkRNau+
         RjIA==
X-Forwarded-Encrypted: i=1; AL+hErGK74NYWDTmDOgo/vHzDHonAlyjJcA1X/zPQ8Ga1AWwiQisY5+/UMfHIMIHHaMCEhT6dt4u51lTUdYeTg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG+OmG/ZNcqBke8P8P5ywZ8ms7ANjWTYJeVgfa3rTyMiDlSOwoE
	Y5yZ2+Ix2S/N95AhuXBZyKlp8O5fwmHpkgBUOQineOkp1a2eNdtk4kwo
X-Gm-Gg: AZFdTZfJWpI3qIm4O8uZgpDIEyNL2oO/7zAhqqt0jrgQ5nyiDSxbWqTbS1qX2FuaL4g
	fQbzIwrcwrHI5W63T30G5fUJAR/66zwbdNJPm4MTHaBPpUqLB5qKSHqE1KahbgqrkXFdFeVI6qH
	geeCgDxFV9waykspSDue+j1vRZznfc/WLV2IJK4ikJkilAxxZKP+Tmj5mEZ1H4eDngE/6GoS9FW
	qqj+PsJ7ZJ0bTiMIFPgWRGMM0sYZXQRg2iYxP8ryeh/Oww94n5eP5uuvpEcMOI5ezwEYlnOtIE4
	8eQ16JONqqJFLbSFMPM0BdeFbuQumR7JuU1uLszxM/8+6NVKd26jLnQMvoy25Q1kraLAAtF/0rP
	tNZJubpYuxFvWlU9l0gj3zKC/4rtoHv84kwrD1PgzTksvT0y6hT6J3jT269jYLVQqsinBpSnZb3
	M2KeD4t1hfyshiKmNtm55reFXpfy4PG2rHz/yBzDqWKrHVqliX62J0pbO6GkGEJi59xzrFFw1jX
	pfbfQ6ZcVBHgZTyvBA3/NIxsGS2rZ9rZpJPv3vgpwgaW5Tuyb1BFfpSDAnlOzDxS+E5bp0PjEyU
	ZvPkEuD+LDrBxjltXPPlIzVW3i8A5HDUTXwLU1qcyGFgZu16xsT1o2VvAxRj
X-Received: by 2002:a05:7300:7243:b0:387:51ce:d2df with SMTP id 5a478bee46e88-38a9a3624c8mr6908627eec.26.1797790126228;
        Sun, 20 Dec 2026 10:08:46 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm17417686eec.19.2026.12.20.10.08.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:08:45 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Subject: [PATCH v2 0/2] SDM630: Add the SLIMbus controller
Date: Sun, 20 Dec 2026 15:08:38 -0300
Message-Id: <20261220-sdm630-slimbus-v2-0-66f04d7a98c5@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQqDMBBFryKzbsokQtCueo/iwiRTnWK0ZFQs4
 t2rdt3lg/ffX0EoMQncshUSzSw89DuYSwa+rfuGFIedwaCx2mCuJESbo5KOo5tEucKXtkCNSA7
 20TvRk5cz+Kh+LJN7kR+PymG0LOOQPufjrA/vb3zWClUgqnWpS+Nyujex5u7qhwjVtm1fv4jsu
 L4AAAA=
X-Change-ID: 20261203-sdm630-slimbus-b8c9680100eb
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797790122; l=2483;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=vbjqDaz6PBCJ9E4sNR3KY/gI5dbgDhy2iIz92SIfQPc=;
 b=D9TwY5h5d1IUT/utt4Mur0NrrGzzSZTZtIbB96LarIGn1Tu/n7blQ4/ZHmhphZLQCjpJFgYPw
 CmRCNNp2zr/Ai05qJcBsQJIofr5XZwWedc3ER+ti5Kbb+6VJTYJo5Eg
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

sdm630.dtsi gains the SLIMbus controller and its BAM, both disabled, and
the binding a compatible for the SDM630's controller, with
qcom,slim-ngd-v1.5.0 as its fallback: the driver handles it as it does
that one.

Tested on a Motorola Moto X4 (SDM630), whose board file is not in
mainline yet, on sdm660-mainline's kernel: the controller registers, the
board's codec gets its logical address and a stream plays. It needs
"slimbus: qcom-ngd-ctrl: Restore the interrupt and RX queue setup on
resume" to work past the controller's first runtime suspend:
https://lore.kernel.org/r/20261203-slim-ngd-resume-irq-v1-1-05a85b6da1fd@gmail.com

From the vendor's kernel, the addresses and interrupts, and the
execution environment:
https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/arch/arm/boot/dts/qcom/sdm630.dtsi#L921-L932
https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/drivers/slimbus/slim-msm-ngd.c#L1794
The two pipes are the ones its driver derives from the NGD's status
register, read on the phone:
https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/drivers/slimbus/slim-msm.c#L886-L887
and
https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/drivers/slimbus/slim-msm.c#L946-L948
The BAM's channel and execution-environment counts were read on the
phone.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Changes in v2:
- SoC-specific compatible, qcom,sdm630-slim-ngd, in place of the
  controller's version (Krzysztof)
- Fallback changed to qcom,slim-ngd-v1.5.0, the older version rather
  than the newer one (Sashiko)
- Dropped Konrad's Reviewed-by on 2/2, its compatible having changed
- Link to v1: https://patch.msgid.link/20261203-sdm630-slimbus-v1-0-deea19192b3e@gmail.com

---
Fabricio Akio (2):
      dt-bindings: slimbus: qcom,slim-ngd: Add the SDM630's controller
      arm64: dts: qcom: sdm630: Add the SLIMbus controller

 .../devicetree/bindings/slimbus/qcom,slim-ngd.yaml | 10 ++++++---
 arch/arm64/boot/dts/qcom/sdm630.dtsi               | 26 ++++++++++++++++++++++
 2 files changed, 33 insertions(+), 3 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261203-sdm630-slimbus-b8c9680100eb

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>

