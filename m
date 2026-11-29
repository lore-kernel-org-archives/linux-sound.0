Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795978705;
	b=yAFLbltJ2iA/z5JSqpVxz1TXYasUvId8Ky1YJyaMPGiIY+12UIq9uM66S7aubSUr+f6J
	 b2WzPbu7NUjBg4STbk2YVCi7RhGNaNaSFFxMzdLUGEYWWFHNnXrja2EWoAH+skMUSDV5D
	 mFqeEYjedWXilZ2ObnlwTAGbOGkdVdfUcv29lazaScoiFv+Xm+yMdClbsyek85c4gna+s
	 LRSVFRJOSsCj2yyytimUK0h7m5U6m56V8pYwA4VbfJx0LiPNDuKRoufwrD+qELnDmBhm5
	 WSbJSC5U3vq3/GFshoypQA23CoKbcWbVYRJC2QI6KEQrsL1bOBbND9/aRu6gOLNXCTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978705;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WcwfpXaraWzVM+l8yBkMyhVwq8cEuuVG6r6yqwFzJc8=;
	b=N26uxR566Nw1IXH+Qyyp3CrYO5DvX3tQ6vQfjhJ0eyO2rzyzoF4W7Klxa33BAa+F+7Bz
	 ysmJdZOavf4Nbe2MCh0NMdD/mwwnyfDwv3zKSby6cpuE5sOLHwDCj/S2NHaI4qlyFl47d
	 8snHOVOBk8wsVUnJIqrQNBIBv991Mq3m4OAY8AH6rtcJVowjLeeOXgLRJO5zUsELcEzM6
	 IJfFFgsRcBrjUKP9h5JFSCF4x7aA/XIv1EBNiI4n/dH+nMSqFXMr0toJ8vVdbhG1SSESN
	 jyHZH74/sscnDOv4Jw22kuuK6gTWZIgwAleb/oxA64NvoZR/02WQy0RBGMVxdDBCWLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uqxv48G6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F3F606A31C;
	Sun, 29 Nov 2026 18:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uqxv48G6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795978705;
	b=QxEsR222Qb7PhIoyT7EUYwJgbJQ4q3zlvyTfrmse54tObmmftnIYdWbUDchOZTzX2D+0
	 0JMD4pINO2aaQv9Fge5QO+gvhNYaPqDBGnHAnYO3H32/XTwQDu2Vf57UIdFTRLNacWWst
	 9yeBPiQR23ELAeHbx3mh2RmYtVoXiRLnSK05Aeaw3GIqn3L5/xYwAituc8YJ/HIjnnMyX
	 MNeVcZ13T352GgrKyyke9NJQrN3+DwtNmO0Sn0HBS9Dp75MyzBgV/TX3MUZ0L/jjfNF/F
	 k7FHTocPphUTYCPuX0PO0uOq6pfYh20n/8cO9vgTuOgaCqr9cruxlnrG+mLjG2LPgQQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795978705;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WcwfpXaraWzVM+l8yBkMyhVwq8cEuuVG6r6yqwFzJc8=;
	b=uB6fOgEuQ7nsfasYrdjle0mBqlhcqyVQjsPXMRBmLeZkBzR/jM8Scfj4Gy3lSnKf2pKE
	 K0W9VZb+g3K4qCZafDxr8+0Mg6LfPY79TLt/xbRpieklTrp0OFXqFvjzDKd87GGiXiT0W
	 po4Aa9tSM1rfOThi5C9R1tIchjxRqzfExf3mYyQGrXQZKT0valDLcAcozcF4WTmsGtUSV
	 ZzEbtNA/KL3+RC32UaeSlEOBil7dQdReeVBaCCXZr67m2BTwnCOEDtNNpcGL9jjeibi15
	 yAYwNvacggDah1FEiLBgk6FCFI2duqH87E92wlaweusiz7dTPnHlsT1P3uWrvKKwKsg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 523E31F00896;
	Sun, 29 Nov 2026 18:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978705;
	bh=WcwfpXaraWzVM+l8yBkMyhVwq8cEuuVG6r6yqwFzJc8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Uqxv48G6ABMPStH1mEhYqS1MnARJpmNkXdyFvTs9o/OjHDBBMc8b4Myu5lcarTm+4
	 zY2pifm+EhMudPgo9PlEqUX7k6A9hB445d5okkzUt//3x8X16YnAnD8/LTDkpJ0C1n
	 JTv9837JJulUP2ImVFHf2dhz0EwSHMi1PYLsvIvOukhSlGA++q3fV/fdyXdcyEk7j0
	 nBZYgCV8N2xQ5MIY7/fmQ72+4tcEfB5ycYqKzeKcqWpV+76NsDGGnjL631yt630i1X
	 bre+ZCAKe3pJdEb+k7PO/n1gGiRftTgbSNJxedhhCipgIqekUeC4VrNZN1SE4cW/X2
	 UmkgMt3HXWalQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A8E8E4E55B;
	Sun, 29 Nov 2026 18:58:21 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 18:58:22 +0000
Subject: [PATCH] ASoC: rockchip: i2s-tdm: Mark the device active before
 enabling runtime PM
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
Message-Id: <20261129-i2s-tdm-rpm-v1-1-d81d9818be1c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAxA0atI1gZMFEd7FXFhNWoErUympSDe3
 WldvsX/B5h4FYNHcoCXj5q+tghKE+jnbpsEdYgGzrgk4hqVDcOwot9XdBXX+ehcQVRCLHYvo37
 /t6a9be/nIn34LeA8L2ORM+RvAAAA
X-Change-ID: 20261129-i2s-tdm-rpm-78293f774116
To: Nicolas Frattaroli <frattaroli.nicolas@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-rockchip@lists.infradead.org, linux-sound@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795978701; l=2202;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=pO1tBUw28KxbLbE/15HBQJKKt9HNLjtrdoiyddvuUfI=;
 b=CzXF0VTikmQz0xSs3IYnieO+/7CFvVL6U7W2QDdVTNvncgdTJmXpIyWZp8f+oqojhDI6oOKUA
 xt5nJS7ECBEAoArVv4felrDB+9ACLaXb0S8ObLyYSFij69I2aWcAY5d
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

Probe enables hclk and the mclks but leaves the runtime PM status
suspended. The probe error path then skips i2s_tdm_runtime_suspend()
and leaks the mclk enables, and the first runtime resume enables all
clocks a second time, so they never turn off.

Set the device active before pm_runtime_enable() and release the clocks
on error only through i2s_tdm_runtime_suspend(), after
pm_runtime_disable() has finished any suspend in flight.

Fixes: 081068fd6414 ("ASoC: rockchip: add support for i2s-tdm controller")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.

Found by the Sashiko review of the earlier i2s-tdm series.

Tested on 7.3 on an Orange Pi 5 (RK3588S): failslab on unbind/bind of
both I2S controllers. Probe failures in the PCM and component
registration run i2s_tdm_runtime_suspend() and every clock enable count
returns to its unbound value. Without the patch each rebind leaks the
probe's enables (mclk +2, hclk +1 on fddf0000).
---
 sound/soc/rockchip/rockchip_i2s_tdm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_i2s_tdm.c b/sound/soc/rockchip/rockchip_i2s_tdm.c
index 023d603d27e7..a1c1ad84945e 100644
--- a/sound/soc/rockchip/rockchip_i2s_tdm.c
+++ b/sound/soc/rockchip/rockchip_i2s_tdm.c
@@ -1407,6 +1407,7 @@ static int rockchip_i2s_tdm_probe(struct platform_device *pdev)
 		goto err_disable_hclk;
 	}
 
+	pm_runtime_set_active(&pdev->dev);
 	pm_runtime_enable(&pdev->dev);
 
 	regmap_update_bits(i2s_tdm->regmap, I2S_DMACR, I2S_DMACR_TDL_MASK,
@@ -1437,9 +1438,10 @@ static int rockchip_i2s_tdm_probe(struct platform_device *pdev)
 	return 0;
 
 err_suspend:
+	pm_runtime_disable(&pdev->dev);
 	if (!pm_runtime_status_suspended(&pdev->dev))
 		i2s_tdm_runtime_suspend(&pdev->dev);
-	pm_runtime_disable(&pdev->dev);
+	return ret;
 
 err_disable_hclk:
 	clk_disable_unprepare(i2s_tdm->hclk);

---
base-commit: 626d2233d48884f22c16011a6e44f905824bd8e0
change-id: 20261129-i2s-tdm-rpm-78293f774116

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


