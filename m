Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798776913;
	b=FL3FApe2Rt2ak7ZhRD6W03xL2J+rKqv1EyCALrO39Nu7QTroD9pnRtyNKeGqoL/QyYE7
	 ORLf4l0lxPYXzAvVcW7sNB/oPlxFvHZmRe9qVKKnF79bsufEajC5bgH/Hy21yfusBvoZp
	 ODUIMP1lXB1SUUqUP9WzYS3pGyRRW2BDwVn3UYfOm0fHi+s5VXeannJGJw5i4Bnz9Bkbj
	 E0Xzi/OG4mckDckC77IaoQCZBXrCNertyJdLLjMfkzPn0IYnyFGnqQsTRj7VPj/MANDos
	 m8AIX6a+9jv/Il9q2FifiRgX6oZNIPXQ7ZOU/6NNoAOrbLHaJAbi7t3ncRVag9UGg6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798776913;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WBz50Yg20zQbo4Bgc9VZcpM0gwOXnYeIiCvaaHgAYos=;
	b=TMzz0hkMHggVaFWHtJqp6aW1SKwfQ1my/NhjGV1/K+bQHQ2PJEAG8vBUIE3jwpZpY5z7
	 No19lwGERqaX0a6OoaqXCjY08DFxdE5jRkYESmebYuqJVnjvrGaNhSOSCDGAKdJw9lr7f
	 i2eWkq6qnxv/h8P25oqd70ilBTQjCgrKrbCDJqEIIss4oHND1mlMw232yDynXTKwm6zah
	 KLcYeXR6555qITb3ucdLS6xb2Ury3l39OFsi7Z54PgnE2QR+PTMiMM/sf/+6/qpBeDG1b
	 556i416UOmqaw6rxYA2zA1Whl+LbT+08vl0Bw8e6jRKfIXzr49YgqlsLpQY2RgPaCiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qetn2XaP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE95606A688;
	Fri,  1 Jan 2027 04:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qetn2XaP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798776913;
	b=uvdN3yKJqWAFX+Km5bRqZG7v5jgAlWQPMGuhXLVim+I2qIi4GhkHwMhewfk2O3qeHQgq
	 n2rn1BxBL7/3Zk/buIC11wukrM4ehOrBkTqR3ZFPGRmO4zPb2Xt+CpB2XgEp1yAOcX/kw
	 34RuA7n7h7Miew92B9XfHuHRyZNVW7T0CpWyKTYLxj1AMMp3b2nVwKlBL9IzisFh7DchM
	 mQ/mN4UDwjBdnXcEI9iIjS4FwXpwKangXRBxzafjcLjxE6ND39QKpjG//dX16IekF0i0G
	 hCKRIhdzHsUaNfQJ6tmEIi5cJijEK/ULsMNrQLjj92WmMrYgbih3SZ5bCe+9VxwS3ZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798776913;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WBz50Yg20zQbo4Bgc9VZcpM0gwOXnYeIiCvaaHgAYos=;
	b=OfadOIshRcMqwvIjAuHXvKpZPbO6bR72kephjj1iOo3tr4bvJMr8YRqILOVrqEsqLHDs
	 YvHuji0M/wN/2Wxe+z+uQqsRk+adSFg9G2yixyfrUj/kLwFkdMUp0N2xG/blzcMjLrvzy
	 4KjBKQKfaaG/eCk+hWnz2GSlKFFgFit48r8hwxB4Y3sVHOKoFxXpBlmpRAKfbVUWbb+ct
	 53hBW201gqufd7M/456ApovcZnXXWGikPzCwL0vgjbFJgIfulRjT3t72l3V1IQleeRWK3
	 HU1QaDMDfFcWy54P8J+xfDJr8YSndHqNLW0tZAYblJbETF4/7glSI8rR2T73jLZnoPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D6D21F000D2;
	Fri,  1 Jan 2027 04:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798776912;
	bh=WBz50Yg20zQbo4Bgc9VZcpM0gwOXnYeIiCvaaHgAYos=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Qetn2XaPmxQXvMVdyVq9gmaAqEpcmI8VBc30EOhhbgEy7WO1B+6BuoURDo6H6PIHo
	 XT6/P2S5l6fkV3AvBz2X4zctxIM0UIi3Duw+Z2avcRLSvioIfBjDT3coyqogm2ZXPq
	 P4mz9G+2yi0YBKA/73JudLyhhzOjyWgTJ5tWZpjJKtMI8HPPC7KfwbwY7kQUdxxRPb
	 9YzOmje/GjEbgP2Gmc8HQL8EFNI8Bqtbxf0LzhIiZA6ZSLG3WsNIWr183FIIgGP6pA
	 Z2gxImCsb8VWCgBDIJiOSVc0f2p2J3uk9mGVRqedyNplqJ6tFZdrI5ejGCbrIpRlpp
	 CaDTbYAai539g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0906354FBD;
	Fri,  1 Jan 2027 04:15:12 +0000 (UTC)
From: Lewis Lakerink via B4 Relay <devnull+lewis.retsim.com@kernel.org>
Date: Fri, 01 Jan 2027 15:14:58 +1100
Subject: [PATCH 3/3] ASoC: codecs: rt5682s: Fix a NULL dereference if
 calibration fails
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
Message-Id: <20270101-upstream-rt5682s-card-rebind-v1-3-795f0f015a4a@retsim.com>
References: <20270101-upstream-rt5682s-card-rebind-v1-0-795f0f015a4a@retsim.com>
In-Reply-To: <20270101-upstream-rt5682s-card-rebind-v1-0-795f0f015a4a@retsim.com>
To: Oder Chiou <oder_chiou@realtek.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Derek Fang <derek.fang@realtek.com>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Lewis Lakerink <lewis@retsim.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798776907; l=1329;
 i=lewis@retsim.com; s=default; h=from:subject:message-id;
 bh=YBBGeHoEpG+OSCQsUJSiPRzc5d2phQBxENydM4U/dzU=;
 b=2mYKqTEzrX05nNqzhWlgq3GuEln7JNS9Vik+mr3op8Ymp65RO1UHRiaQC+sSDg/DNKCO5BO90
 5gKWk8XpXHVDIcTHp0iyguipCDWaGm4ho6e+WQx1DTWrohYXALQK3v+
X-Developer-Key: i=lewis@retsim.com; a=ed25519;
 pk=CexlkDNYh7/WrDMRbcGAlwteGmxj/CqQNuMsW1iGNOs=
X-Endpoint-Received: by B4 Relay for lewis@retsim.com/default with
 auth_id=2048
X-Original-From: Lewis Lakerink <lewis@retsim.com>
Reply-To: lewis@retsim.com
Content-Transfer-Encoding: 7bit

From: Lewis Lakerink <lewis@retsim.com>

rt5682s_calibrate() runs in the i2c probe, before there's a component,
but it uses rt5682s->component->dev to print the error if the
calibration times out. Use the regmap's device instead.

I haven't seen the calibration fail by itself. To test this I used a
kretprobe to make HP_CALIB_ST_1 always read as busy. Without this patch
the probe crashes:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000010
  pc : rt5682s_i2c_probe+0x474/0x91c [snd_soc_rt5682s]

With it the error is printed, and the card still binds.

Fixes: bdd229ab26be ("ASoC: rt5682s: Add driver for ALC5682I-VS codec")
Signed-off-by: Lewis Lakerink <lewis@retsim.com>
---
 sound/soc/codecs/rt5682s.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/rt5682s.c b/sound/soc/codecs/rt5682s.c
index ace7451030..7d668b370c 100644
--- a/sound/soc/codecs/rt5682s.c
+++ b/sound/soc/codecs/rt5682s.c
@@ -3054,7 +3054,7 @@ static void rt5682s_calibrate(struct rt5682s_priv *rt5682s)
 	}
 
 	if (count >= 60)
-		dev_err(rt5682s->component->dev, "HP Calibration Failure\n");
+		dev_err(regmap_get_device(rt5682s->regmap), "HP Calibration Failure\n");
 
 	/* restore settings */
 	regmap_write(rt5682s->regmap, RT5682S_MICBIAS_2, 0x0180);

-- 
2.53.0.697.g625c4fb2daa


