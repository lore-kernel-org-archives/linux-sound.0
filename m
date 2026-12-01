Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152219;
	b=VmRrzrn1AymY9tHWA24y3rqUwraSQDtgNmNKkx9uVH5foJcvY+SM0392ZEDmU5hpEXbj
	 ykTNJkwYhQjnkHWCm+DvFR1Olmjnrhig2HUtwSo5uPVNG5Itwu2nKwec2s3hjMUU42jo4
	 YiOvq9Ecz+JmH2Ks1zjsWEhUIWkkf3ZMJYGx9BG23GqAyTMnvgNkO8aWq5kny5DkVyMrR
	 SoWVyr6MqlJNddSuUxHp5+kfT8hzHmuuK+k4+VDLfgQ3j9R5YGrmKpNoY/zlu4kG+xW3l
	 KG9AKoY/lHSXrzGZVcmyoNMLapIP7hr//ley8f4I2TQKfgt1qLZzsejGyGAnHMbC/eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152219;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q758HQoVYr390N/Ok2lG/rlaMUzwVnNAYhluyLr2Ubg=;
	b=WIuFvLJlS2vZKz6ht6VJABV3eaCDtshfu+f03zye5zzj16PTACr7gAe073plgQrrwuej
	 ISuqN0CJGH5dRaJJCAK5UR8rwGBEnOwym+je4VgE6+s4iBqtJwDk9PhlPSc/qy37H/wGS
	 oH0mbT6oASoQO7OXmRQkAulpTAvircPBbIHy93Hz6nQtuNwVmI3sFOSmExRaImQU0iBoR
	 KPBg4iLdyuJkeOMea2UOfHILEFrS1oZNCB84fVUM0iPaxc2PXcTVyeoaWeOZLcjs3se0g
	 OEQRfc3CQt8euPw0nkASVwyyMe1RmkMzjL0crlpz6YNlzyZLMYrhuoslU9oJwWXHl9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cl/eQQy/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E244606A31A;
	Tue,  1 Dec 2026 19:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cl/eQQy/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152219;
	b=nJbOWrYalmoZIB3ExMiO4gHe+XDwMRD9kbfi9ELbEOD3XnK21HEuu7iqVDfLIYwsZpua
	 7zkRcSmPvhPcMddkCL4UA6a55fifNCWPqbFOIbjrQENf9IlvC8O8AilmAF88Jv3NqqbOF
	 bewsjbSZStF2Sv3eFHee6eTZBrpnt5V9NGq6snP3D2du+eMMK7B2QPRNbC719QMqFevOp
	 3KFObQdbtodIRWxvwYdX26hEd15TREOPmlX9oNomCg9ZJu+5gRCNZu3AEf24nofQy+Uui
	 Ma9W+JOTPiLnemAKxES+Y5DicbPcDOE+8jmQv5IbmK28WpJyBODNvQpLb3/1dK3x0bw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152219;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q758HQoVYr390N/Ok2lG/rlaMUzwVnNAYhluyLr2Ubg=;
	b=Yx5YOAjEq5uMPvyw77xbfvokp9FC+hJ85EfaVXEjehEN3LA/7TgEJduPs358Jwhjse0H
	 L2d9Wr7jIsQKB2ZZyRrXiNM43DmEUu+7fH1+ZOHQC5oKIwilz6GJmDrtzuoCQlWJIG19F
	 XPCl2Kony/5Jdk5ne9pJWQfG8JVggvrB8n0uFRXAInRSWSsfT1B05Dlgulmd4HJWgRghG
	 KglSkJUiZPaP3ktOINp2Mi5k6XIYmjJtKh/tETnoXrLqi1B5C/zDp09WbbTlAvECt9Xcv
	 TiIxGt4pUA9RTh4lE4AnlUMrrSQWALN4YQ1vv3RhK8Y1Us5v9lfqdxdG4e4/eaRqQjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 53EE71F0089C;
	Tue,  1 Dec 2026 19:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152219;
	bh=Q758HQoVYr390N/Ok2lG/rlaMUzwVnNAYhluyLr2Ubg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cl/eQQy/lD/Ob5SQuJ0qlZODFZvp0ll0+AnYhEwjbHhGlEjOduFnaqan2Vnfi67wt
	 GiaJX3iY/ANfROLwgaIPkbc4i4wRTGguMAEEL65+ZPAltmQY2pJDXVI9DBU3DKhxU3
	 gziO+T43Mm4qlmd9I7JDP2A9LQwM9KenIKfYArqSyZMdtjvY6th7IYtjIQNOSCLe92
	 9Bun9VV7bgwmLYh9/KySH58z92ZHYWXbWh2A1+/aR+XdCbhpWXbF07QbXVdGH3No+m
	 Nq+6VrHtCCklAUypx0FjuaLoB/2qODoTL55xOUXau/BDPKC8bvsbwtM86Jprgu5jdl
	 dS0wxPPtSpqtg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A7F594EF70;
	Tue,  1 Dec 2026 19:10:12 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:07:05 +0400
Subject: [PATCH 6/6] ASoC: codecs: wsa881x: Disable runtime PM on unbind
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
Message-Id: <20261201-s2p-asoc-rpm-v1-6-477189293ad4@mbzuai.ac.ae>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152210; l=1497;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=k+wtTbJGVvORlDhDKtAK7ZhlhFVAgyOuTIbHfrRmwrE=;
 b=sg/1PMhbBQ3gYB1AMldTI/RKYOirSeglQ+4O0TjNiXdvdvOx3+K7SJSjnUj/tO54nX1+JuvGj
 IB/bsIHxnBBDb58yUVkQnhdwtNskV23g5JKX6lRY8bnf0Gdct8sHq51
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

wsa881x_probe() enables runtime PM, but the driver has no remove
callback and nothing disables it on unbind or when
devm_snd_soc_register_component() fails. Runtime PM stays enabled on
the SoundWire device and the next probe prints "Unbalanced
pm_runtime_enable!".

Use devm_pm_runtime_enable(), as wsa883x and wsa884x do. Runtime PM is
then disabled after the component is unregistered and before the
regmap and the powerdown GPIO used by wsa881x_runtime_suspend() are
released.

Fixes: 8dd552458361 ("ASoC: codecs: wsa881x: add runtime pm support")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/wsa881x.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wsa881x.c b/sound/soc/codecs/wsa881x.c
index f6cba55288e0..d2599b142199 100644
--- a/sound/soc/codecs/wsa881x.c
+++ b/sound/soc/codecs/wsa881x.c
@@ -1110,6 +1110,7 @@ static int wsa881x_probe(struct sdw_slave *pdev,
 {
 	struct wsa881x_priv *wsa881x;
 	struct device *dev = &pdev->dev;
+	int ret;
 
 	wsa881x = devm_kzalloc_obj(dev, *wsa881x);
 	if (!wsa881x)
@@ -1149,7 +1150,9 @@ static int wsa881x_probe(struct sdw_slave *pdev,
 	pm_runtime_use_autosuspend(dev);
 	pm_runtime_mark_last_busy(dev);
 	pm_runtime_set_active(dev);
-	pm_runtime_enable(dev);
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return ret;
 
 	return devm_snd_soc_register_component(dev,
 					       &wsa881x_component_drv,

-- 
Git-157)


