Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152227;
	b=4ILtVVa+4ODPJYNRituWQqAH0tb/Fz4ycKphiCkzxqFItfBvPSf5qgPpTxLAAGEFSvqS
	 2ASMklnNJYtvN6N3b+Z45GR2KTFkJlM/c9WL0n2MvkMH7gRcRrO/vYDfFKQnhrrmw1nIa
	 mXD79TlknUPIBhbPUCOdE04VwsCQ29uaJQJcoNeHAQbTHHzYUnnUJ6u/ggaKSpt4Mf1tW
	 6igyxicxbZNdQihZ0h7XaoCWtFN45s2s+JMjoy8WNtaKDwdYrRzToKK3s3Tsg9vf+JK1d
	 cU80wNmrqZSfQvKlPB7z6Wp3nbKnIJW+91kRifxL3uxmOnvxeiMOXF3ZhsIUEbLfzYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152227;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LTpl+Bh82U4BOZW57wLNVHlzkJtg7PtMfeYqDRuvYUc=;
	b=2rZvYoL9KppVrqYQTEFQevBT7LU0dQPG8tRdDQZaLcQgmB+SRH03wSmrJkg046ouUJqZ
	 8GOfMx0zq9utVL6yMeWsTlrp51fG/LiHkLmkYAjAKxjRjm9IueWnv5oT9FxEkZYZ6LosR
	 tf+lHrcSSixq9dwFWLdlMRoYtXeRuL/Y6YjQWndtgYtwLHV9We8wiJemJ7EzOKtF9orCL
	 M4s/zMe+41+lM7GkwNFFqIsOvsxhHihP91frCIsVicERsPBISoFgITWif7OYIhTr6lw+B
	 bx7XhW8ogOnODcY/gf7cP8qV1NmRNLZXv9WGV31lVpos6WcOlpQbRUHutek3sSZ3Vqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ue4YIMGf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21584606A31A;
	Tue,  1 Dec 2026 19:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ue4YIMGf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152226;
	b=hxjf+PJe8FeQaJsdQC425kcGLvOqf52dT3fTVRblv81B8XkUr0utf8p+tJqRLX4MPAPh
	 LtGLvgOrT5OjMa/KgGCGGzBxckBHK8vQwJVDNLE82lrW4uBlFZpZerQqeVplNXmVh5CdP
	 tZTJKhkIFq/Ph33VWO4eO9a3sZ24tFOw2nqb6J3VYDP7wUITjx0xT5urkwS1QBjqJBqJq
	 QzBAFYsPcsCX+00m0NQo8u0VWzuRLRim063cKlm/Ar7tXvuZC0d9Qh1hFZiDdZEEy5Vmd
	 wPa5bzCm4lhKxvx/IV9I5QF/cIkh/qyLYAYOeptbUQeTlKlSblL/XVVoo0U4XClln2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152226;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LTpl+Bh82U4BOZW57wLNVHlzkJtg7PtMfeYqDRuvYUc=;
	b=b+Xs/F9szIcPTON4/GTNL5Wby4kNutYsfkVB0xlUnWNxWVEoFwqabYbtez+FP8RKu9Vw
	 ryHDXAJF5P1eTKyaXwZnK/tUG4EEEFksLpqmu0TzYrEaEUzAVziSB2oDxG7bibMhCP1cy
	 HlFPd7WGo/6cc6kf9M+zhVyC8RV5qPp+V4Mo+FUjCJmnAdrXsXmcQmizpBpCICDSpBPzO
	 Pri2IIC6k6jb+nHBSF57rNNMfdZ6PhhK1tpy6FjwFRxTG9rcJAC6oTtkc/6vA4mmW39IP
	 8e/1hKfJRZxc2qGEK5hoMhcOQVSr0VnoQ9NZQfytWw1ufCeSgEUFM4A9gOYgmC8NvAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 51CD81F00893;
	Tue,  1 Dec 2026 19:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152226;
	bh=LTpl+Bh82U4BOZW57wLNVHlzkJtg7PtMfeYqDRuvYUc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ue4YIMGffFDuhptmVMxAAIi3rOzDLMXPLFPaz80vJzA/snSMjbb1x3RaF3xP0jfae
	 HzJ57Cx9nfJ9sB4CVd0EGvJv8UGXknUEaWloS2NwbA8evkqA8TFJ8xGlOfl/ckqeql
	 Ece52LAVJ/BwI/7rnktR6rGDPSkmxJn0BPJdvpuWjNiX2313SZ2vNTZ9mV2/kUxBBB
	 RQNCqdBmz87te+KAztGcg9lxxKNU4saMB6q/p3qHANvBPRgk1w8uvDSIwD2m+gWpVD
	 4uJWkVkAeQy0nltU+7LjOC8O2pVS2RZO9UKczMhqkagvpZxUWmaBxu3/N5EVepeOnt
	 xaELUwvsR0kNw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8440E4EF6C;
	Tue,  1 Dec 2026 19:10:12 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:07:04 +0400
Subject: [PATCH 5/6] ASoC: codecs: rtq9128: Drop runtime PM reference on
 probe errors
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
Message-Id: <20261201-s2p-asoc-rpm-v1-5-477189293ad4@mbzuai.ac.ae>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152210; l=1713;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=U8PztCVEeiiGCg6BWVTLpQz9qXG7l5S9dT2jhHybOcU=;
 b=DCdr/7N55xf50vYrfqazesUrgz9Dq6YqQasT1q/XdkVukkxRCgjLc8AW67+B8qYTQFOA/gP4/
 Z1zlN6+Nq0PCEqxJZt3SVA7RBV4YY6gxNiWzt4/Zpp5qKM3Rqc+JrIx
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

rtq9128_component_probe() takes a runtime PM reference with
pm_runtime_resume_and_get() and then writes the init table and, for
RTQ9154, the AUTO ULQM register. If one of these
snd_soc_component_write() calls fails, the function returns without
calling pm_runtime_put(). The usage count stays raised and the device
cannot runtime suspend.

Leave through a common exit that drops the reference on these error
paths as well.

Fixes: 736064c64cf3 ("ASoC: codecs: Add Richtek rtq9128 audio amplifier support")
Fixes: 6be9ea62afed ("ASoC: codecs: rtq9128: Add compatible changes for rtq9154")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/rtq9128.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/rtq9128.c b/sound/soc/codecs/rtq9128.c
index a6d4a81ff181..8635ccba39a5 100644
--- a/sound/soc/codecs/rtq9128.c
+++ b/sound/soc/codecs/rtq9128.c
@@ -484,7 +484,7 @@ static int rtq9128_component_probe(struct snd_soc_component *comp)
 	for (i = 0, curr = table; i < table_size; i++, curr++) {
 		ret = snd_soc_component_write(comp, curr->reg, curr->val);
 		if (ret < 0)
-			return ret;
+			goto out_put;
 	}
 
 
@@ -492,13 +492,14 @@ static int rtq9128_component_probe(struct snd_soc_component *comp)
 		/* Enable RTQ9154 Specific AUTO ULQM feature */
 		ret = snd_soc_component_write(comp, RTQ9154_REG_AUTOULQM, RTQ9154_AUTOULQM_VAL);
 		if (ret < 0)
-			return ret;
+			goto out_put;
 	}
 
+out_put:
 	pm_runtime_mark_last_busy(comp->dev);
 	pm_runtime_put(comp->dev);
 
-	return 0;
+	return ret;
 }
 
 static const struct snd_soc_component_driver rtq9128_comp_driver = {

-- 
Git-157)


