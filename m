Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152213;
	b=zP/Q9qOsv4eiUjWYSdU9Pej6uogWWufIp/u4MTJRaSRMwY3nYD4K0j935NI38M/t5KTB
	 eAZM0l47EyCDYLPG9woJDnnfTJq3qDN5ByHXpveaqlXO/bFlRqfhqwffTSn1uWucLfXeI
	 dZb+SKfbByJ8cMIuKB/i6GktEbm08TwKoJnvLncdFmEVlbzRWNyPco5LEDP26VIMumCF8
	 oD/QeW/6LJ5x46jhJH6yyp1vpACtCHTtPtN+88snzyCkK0t1+ew4eeWCuk80mEZ6BydWk
	 ckck/4eEfJH6vVI4aRH/NDXt3SNbE8cnAGuedeaRBbVcIIwAb/KuwBpXGciaO1VXTug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152213;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fdKt6a0sWoJtCapy2QLYWIkhkX0WI9vw7kHWH/KNHDs=;
	b=JuCqvuWG4qRqH/HN5O+7cpB7/2led0lOdeFnZFXCrcvZY3uySYka3OSajThXBEIgF0nd
	 qcm9ilzrHDuukKF2YGQy4blfrUEsiWe4bOPE438BUZTzyiMa6Ff5we6b5tZz9BUfUHeI4
	 KikCrgwVadTwlaVoezpod/hPAnMTmmu6RKiOI/gS6J3qdhIwfbCgT8/KyCG3q8G+YbUPI
	 7loMpHQN64L248w8F5ft51hmAbzB6zoQrt82jd9F6A5kEwxeXX8F33OIQAbT87EIq3ntL
	 Q14i8EDf4V7UaW/g5ZtygIAufsO3dUpbMdEuIp6w49VNJwMBWkveaK28lnEeVFrgcQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TI8TMAOB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E56606A320;
	Tue,  1 Dec 2026 19:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TI8TMAOB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152213;
	b=xjBJFXDlk00ywb51D8HIBAJwEVPgFanZhAVsgNY4FpiA4NTNtnbnzC9kdu11T7xVHTfd
	 X9+G9BRLRptOwUtubUXI3/KPyoTHunB7oaq9jbLugt34hWxSB3n5UDR8UF8vVRamYTn9K
	 hLDNx3sVemqRWFz/QAvgRnGBMj4V+zG19dzOXU8kg/dAKqcV1/rOUzTGQnMnBQ8Bj0Hjn
	 pBokBhiNBGozHmSUwmAAy10HdDcX9LVv7hfUYx39+wdQk7LbWgVPD2337IIlj/SdBbjGG
	 xW3xjTbLePyYiWKwkpAkKeWVDnZYdM0Ydf+61A4GBLtZdL8sLzBUBUlX1Ud1C0ZBiOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152213;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fdKt6a0sWoJtCapy2QLYWIkhkX0WI9vw7kHWH/KNHDs=;
	b=Mb9CrVuRf+wJIyjh9KM2RVxQY/T2oIFUiw+HEngQUO9YXiMpzsd5foKmv0suHsAus2Bx
	 vvlkOhfolN+FDck2hu3QFglS5S72xdTj/FYZLjI5//sWlg0q5FnbtwNhrDjmDT6riDRzs
	 /npx+KswIKuecCzkjePLZRegVvGnmFfK0GTyqJX/3md/KXVKKSIyJHpDyrv2C0/bJt8Ps
	 NiFeIMkjMA9vQ740aDuIxsJkreyPVoFnrGvQIoy9gYSM4iYll8WvkuwfIpYL539mSWjzx
	 UWA6Rdq/pkXPnjorMNBCDfzWX4fAdWupFyDAIfDtcFarUZUbEEMogynOX7ioLie8Zkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 67FC81F00898;
	Tue,  1 Dec 2026 19:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152213;
	bh=fdKt6a0sWoJtCapy2QLYWIkhkX0WI9vw7kHWH/KNHDs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TI8TMAOBQCedLgSkoTkJFDb58uiFfJS+luns+9gf9EsHowpCB2P1U0PcURuueR5kk
	 xlF7/OWXQWm2H34nRvV9YrPKI6n/J02a/tl/QWfGctsooL+eXtg8zsEFUcZ1C2Zrhy
	 arnm4VPS5jbnxH2WDVd1pn+/hHjM6iS/9mv+Ge3fEKQFEl1BRBtfGgE//Wks1BWVMu
	 nk3pZOtnl66Zyea8cpeXKOn5q7bC21no5ClC8N++4wE84vsv2K3Fc+5m68EqiUTbq6
	 m519NF4Sh+6HGic71HaKbW1c3TJn0LsxZu8zESDcvoIowLwYSfjJ2OiZ9nlmIasA49
	 7rQ3cORdfFeMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E963A4EF3F;
	Tue,  1 Dec 2026 19:10:11 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:07:00 +0400
Subject: [PATCH 1/6] ASoC: cs35l33: Disable runtime PM on component
 registration failure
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
Message-Id: <20261201-s2p-asoc-rpm-v1-1-477189293ad4@mbzuai.ac.ae>
References: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152210; l=971;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=HcdSKcUMBMXpHlDghDD0qr3N08dE4ZETSJc8SxFRByk=;
 b=oG38oZBCzXxGnvzZrBBs6dzpqQ4T55e75w8FnMVmGGPhmjGb8eccmNz1H1al2w0tHU+ntnoDl
 N43okSPDAdHCVxYCB5dG0VQ4jNrVuCpldqjNjaC1/TvPtWeyD5TT4Yq
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

cs35l33_i2c_probe() enables runtime PM before it registers the
component, but the error path of the registration does not disable it
again. remove() is not called after a failed probe, so the next probe
warns about an unbalanced pm_runtime_enable().

Disable runtime PM on that error path.

Fixes: 3333cb7187b9 ("ASoC: cs35l33: Initial commit of the cs35l33 CODEC driver.")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/cs35l33.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/codecs/cs35l33.c b/sound/soc/codecs/cs35l33.c
index 40a3a7449a66..f3d0843fb5fd 100644
--- a/sound/soc/codecs/cs35l33.c
+++ b/sound/soc/codecs/cs35l33.c
@@ -1245,6 +1245,7 @@ static int cs35l33_i2c_probe(struct i2c_client *i2c_client)
 	if (ret < 0) {
 		dev_err(&i2c_client->dev, "%s: Register component failed\n",
 			__func__);
+		pm_runtime_disable(&i2c_client->dev);
 		goto err_enable;
 	}
 

-- 
Git-157)


