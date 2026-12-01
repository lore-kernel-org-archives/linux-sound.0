Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152213;
	b=tMmvfocQ9zMu6qSnH+rMvyKp+0I34lhP88nSIcpCEZyGqLahaywAVgbMuH1v7140PuRg
	 9rDqGwQXgnW8s9DGByjtzRxwqeAT3HxQcknbabhtkURcfpPfkowBl0Au9O0/VdJnIoA36
	 ugaTa6zfFG8+rB3p0hoFe5cKFLQUr3446YU8YaARpc9PgY5mbfEo3xeaIfWwuvfIDsJr1
	 AOLP3sbfs8UveOt3zcrj//PNC4JBAfN68gPU9sJp28js+XO7wUYIGaSMhzOcTuZtAfNph
	 nKrsCJtVqgO2acC7IfHeprz48qEaEUYNIYoKppOSKmGbQTrZe8TNX4EcgcinYFL6LFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152213;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=a6dUmax9Ws54lee8YmrWAE5jSi+MlG82d86Ux5b9DnM=;
	b=gmZ4pfO5/UBJkK67LI9N2qPZVavXw6sx/iT/iZq01knAJ+xhD8vOPt85m0IgUQHZvXYC
	 7GjIoyN7MPALpC2G9tWZlXJnE5qqG6xI8gMIBSsTuWMVswCyn0utcNOF3X64Z0i98C9EO
	 8v5/8Bg+VVH1bD7FDDg3v5vqS8i2t4gk9yWzMrGomDGMSbNetUjn1cspxwnctfgCww5z4
	 7HaUcqPc30+KlcNg35NRkt9Pzl+OD0au8wB+cVoLN7i4cFRbi4uOw/suZ5ae5rju0Tgza
	 5U6Of+K+UVNfcp/teaMNG7qMcpbIfs9uxZQ6NPE8Czog9lkgHiN8aOabvsvCEBMLn4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfJdmkPO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31517606A31A;
	Tue,  1 Dec 2026 19:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfJdmkPO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152212;
	b=FApJrev/4sjIT2EdDjLSfi0ztvGyknN0aKn03q8oeyLEnLxlZ72tMsajJX0YX+F7x+PM
	 BImybUBIeEOfOmgf/lM0H6zDiV1RuGpGBULL+J0syhWR411CgSL0RoNKxc6Odkw02/30O
	 UMaM9gezAb3bCkyfk6craMFSxtvot8fC9QQDaQb+Qv3lNhwCmvpREuApewFxn8utEf4hf
	 E0roW2W2r5Dr1E2cHmDuayovM72AGBYo65npQUfUMysYqjyR8jiKYT1ZMMzojkIXF2Zz0
	 1OseXtyV3mfyUkx9NxUh9Lm8iY1f7lKlbWazVyEI5pAZAbkFRcQZ0OhLQYcvZ+ZtPow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152212;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=a6dUmax9Ws54lee8YmrWAE5jSi+MlG82d86Ux5b9DnM=;
	b=VGggQ6HOR2c4AkmCmsTxBO/xOXLe7iUve8KdjyTNAmTtLJS5fKjkBY1rpwyofDhhq/Ui
	 AQCJ8PZrugzOMVrKdZwIY7V5x80x/UzuKI1mIlSgbO53VS/zMid9dr0Y8BoioSZRYZSre
	 WAYlYEAWdbAwwkk/BW4tn9rFeRl4a0azsp7YB8Rt7jsuRCbDbHTbIOhFyq0NiLMNU9Oa1
	 IC7kTS2WVaAmPpaV1dTIZHoIIOGc4v7nO6quco9ItWvgiIFRHYj1dmp3V0qjCnw0UVHcD
	 trguPUM6m2k40+bYed6RnDVPRy0viiHikzqNqzwlmbzrtzhiN+orY+Azo4tED+tpDcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E8181F00893;
	Tue,  1 Dec 2026 19:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152212;
	bh=a6dUmax9Ws54lee8YmrWAE5jSi+MlG82d86Ux5b9DnM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=RfJdmkPOKoZ713xSa5gAmAw6gR9T7WQ3WKJ9n+TwFh+KuR3dhk2b5mgKglNHm+P16
	 YnLmKYB/dGW8Q+9KzFj1lLoaj2XrTWpOrXeSY5sKjggdKDMtfw6Pm36HrvE6yqSOOv
	 1VSZ/M6fCY42Oh2hYVYsFURzIgl8oAtKh4FNzYXSvtOEr3iFCmzMKvg7qGBYfNmBp+
	 gGWfcKYqF/mcs8SvMdE//QFYwDJ1Iuwf+MIVw316LrCkzJS2g3NZiyC7oQfo5HYkoe
	 NeCPpKdrtwj/QAW04DBBYXK94yLdvlV5SlzQz9jvSrspisvEsRuqjeo0kHcdNGwDi4
	 BmdEkD/YP5ZNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 815244EF5C;
	Tue,  1 Dec 2026 19:10:11 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Subject: [PATCH 0/6] ASoC: codecs: Fix runtime PM handling on probe failure
 and unbind
Date: Tue, 01 Dec 2026 23:06:59 +0400
Message-Id: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB1IUuiEXkVcmDjWEaoho1IQ7
 25sl2/x/wHKWVjhVR2QeReVZS6wdQVx7OY3o/TF4Ix7WmcsqkvY6RIxpw8SPQINvafgCUqSMg/
 y/e2a9m/dwsRxvR9wnhfMEVSscAAAAA==
X-Change-ID: 20261201-s2p-asoc-rpm-773b7fd87b87
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Zhang Yi <zhangyi@everest-semi.com>, Oder Chiou <oder_chiou@realtek.com>, 
 ChiYuan Huang <cy_huang@richtek.com>, 
 Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-arm-msm@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152210; l=1579;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=WhjJrSKI1tickqfz3npILDuXmjI+k33hdcZpNLumm3w=;
 b=qUdyouChJeZC6n+2uM+9C/RxBacuQGUn/DbqDRdMHqMpLdw8kJVLgy3X6g6szjPKECj04pXxP
 1jsInnp3JK7C5PgIr+F+us9rZPx0STA+SpZZPnZFVvspsI1p8pw7rGY
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae

Six codec drivers leave runtime PM enabled, or keep a runtime PM
reference, when probe fails or when the driver is unbound. In five of
them a later probe then warns about an unbalanced pm_runtime_enable().

I found these with spec2patch. I model-checked the probe and remove
paths of each driver with CBMC against formal specifications of the
kernel APIs they call. The specifications are checked against the kernel
source, and some of them are proved in Rocq against a transcription of
the kernel code. I also checked lock usage separately. With the help of
an AI coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.

---
Arina Kharlamova (6):
      ASoC: cs35l33: Disable runtime PM on component registration failure
      ASoC: cs35l34: Disable runtime PM on component registration failure
      ASoC: cs47l24: Disable runtime PM on probe failure
      ASoC: es9356: disable runtime PM in remove unconditionally
      ASoC: codecs: rtq9128: Drop runtime PM reference on probe errors
      ASoC: codecs: wsa881x: Disable runtime PM on unbind

 sound/soc/codecs/cs35l33.c | 1 +
 sound/soc/codecs/cs35l34.c | 1 +
 sound/soc/codecs/cs47l24.c | 4 +++-
 sound/soc/codecs/es9356.c  | 3 +--
 sound/soc/codecs/rtq9128.c | 7 ++++---
 sound/soc/codecs/wsa881x.c | 5 ++++-
 6 files changed, 14 insertions(+), 7 deletions(-)
---
base-commit: 20ee6031645dbed8ddf8f4833edf415f3760607f
change-id: 20261201-s2p-asoc-rpm-773b7fd87b87

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


