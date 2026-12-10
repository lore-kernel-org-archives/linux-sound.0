Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796902780;
	b=VXSICm+MWc7KQmOdP7nQT+csNAZjeizoO6Ui8NtsrkHFxdJu+ZWYa/0F/l+peGVyJ8Wt
	 Phh02ct+yfizU+knjMTrrbPi4xphJlnOSaYRnBttJWAfxSMR1bI5IUVRxQ86e8qnsjVf/
	 GuC6SuAZ5mSTbrh7vVRctmnpHNw5Lleu5uN2IqJxBkV1aumgVzgmWP5bjCyWiNZXYaMeF
	 8DWdSISKPnpZbOB+MHM8yTzhplsZkN44kWNzvdoJVgFEKBJ4P+QCINdlTIBx/Swy324W4
	 fqgu5rh+pI9LttVkjWpYDOix5uYm0Go4PAcew7e7/pByoxKsoUEw8ScPk54hXXG5waA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902780;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jdanvLdjs822XsFKXbMBqqhdGTbjhW5LY/PvyQm2aeE=;
	b=LtK8RlkLol2NhOgNrJn/WywOz+x6F5mvW/XAG+sm3y5gASDflFbyZHjCl9qWyeQM1JF8
	 05m9BQMwtdwD5bhSNdvrh+aPCZFGqM+F9MGX0SsA2h1RX5Wx1jdH75/VfY0znTsNJvnKy
	 8+TQ6ncv6JxwQzaBJ4UZkQ5DGnq+MHWgEaJHbUzQ+Yx1NUeR86kYFBt20e5/hUWWaLK4T
	 +dIVXl+Lly1dWp6FXp9xilkmIhrCyUmFdfcHiX+zI5k49pqmiWuyrt8PXNBhUaQcS3+Eg
	 qeaburp3ANbedejaAnH6YEL3XktHJ4sIpMaCC+zet2IkG0kPpMISnC/M8XepyFn4w5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGrby3wK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A608E606A31A;
	Thu, 10 Dec 2026 11:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGrby3wK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796902780;
	b=IsNbd3DyS2uQgCfCzxsUYV6fia5AJsgSC3LXOFmSBcV8rZC24wmKlbFOZN9OTSCjQ+Ur
	 PwTFELW0OonPh9xRL/dKd4N1EwcDNvD1NBpuDkGigzfCSj6/geU/WaWV9DUUK+/O9AmkS
	 VC4InCjYoN5Twgdi2l6Y1V3WiWfn/gj3XSqlt+aWiie2tiEuxnJsYKpXVs7+5/Rr3ZBQR
	 mZ/gWcmlKm12X6u9RgD+Rsk+Vti0L6BtgReW0Ly/rVB7Zbd9e8H5eQJPjujkwBp5zXz10
	 GwNHcYiM+eFSk022gexJOnu5rKSixnfJ0iqwuMLLLzM+s3dikixo0MYbfF80MvAe2uQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902780;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jdanvLdjs822XsFKXbMBqqhdGTbjhW5LY/PvyQm2aeE=;
	b=cV/wmEbBziWohQA0vdsRsPvsRrO6K9hOohE4LhTdsTBIiaIW11R6qeoJp3PW7JbUQTyJ
	 KfFL9cF/t5jpUAa4DzmRDjdn6c9IUp9D4z8JRlqhAdQYy86s5ww+nc+V8Vqs9e1fGXCQq
	 OzSe0Dn67nQKIMczLpniJzFGr/mIiUBSm1ph0DaTZSrZ0A2TT224bXhA2J40Gk/Rv3qa9
	 O0ARn/Ew6lt5EKU9WorGEGtOMUGae4aSM7tCj8D6x8H8JIyfXjW2wG5R62ehfiBX+i/hy
	 DqRsNp807FPnRdxtamUEMzlEvqxMckjxF7eGWF/phPOlRLJhSuscLXaUUs2KywF393g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D06A21F0092B;
	Thu, 10 Dec 2026 11:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902780;
	bh=jdanvLdjs822XsFKXbMBqqhdGTbjhW5LY/PvyQm2aeE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GGrby3wKb2Nbp4cMBGDs8Tvrk/+bF2mVb6T4mc+xl+uk59VtRnqFYnHd+5UOBBZWk
	 zaySMSauArFfNNcAKwAw0jfYtSqpakIwshV3oQGByOgyD21GrQiNJT5JPrbFMItN7O
	 v23hb/piVhZ6cCERp0MVPfpphwUWZ1jc+HajfrkfRCS36LLCGzQjw3BQp51LLvyCZA
	 IkKT8doZTEN5159XN0t4bgfQFcAJECfiqX+MjIMD9fZenxtily7bF9jAPApzwpuB5G
	 NH/nJwOyllfdES5HvALLirUe1J0N/WSVZKlxQgiPnFtEQxUxhDDp4B8oOeSbFGdHJL
	 PtwXRHesy8O9Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2FA8D51F5D;
	Thu, 10 Dec 2026 11:39:39 +0000 (UTC)
From: "Alex A. Mihaylov via B4 Relay" <devnull+minimumlaw.rambler.ru@kernel.org>
Date: Thu, 10 Dec 2026 14:39:35 +0300
Subject: [PATCH] ASoC: sgtl5000: Retry reading CHIP_ID after enabling MCLK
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
Message-Id: <20261210-sgtl5000-mclk-v1-1-05b8c90822b5@rambler.ru>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MD3eL0khxTAwMD3dzknGzdFNPUZANTAwujJMMkJaCegqLUtMwKsHn
 RsbW1AMnGUq5fAAAA
X-Change-ID: 20261210-sgtl5000-mclk-d5ec05082b1b
To: Fabio Estevam <festevam@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 "Alex A. Mihaylov" <minimumlaw@rambler.ru>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796902776; l=1333;
 i=minimumlaw@rambler.ru; s=20261210; h=from:subject:message-id;
 bh=ugcEtaKouG9EYbBNaVBJ61v13ADJJLH5ctd4gEV7eEY=;
 b=ig9T7Or8/1yCa3OguzF49Nj9RWoeW0MpRq/HAFR2fkGycZjDeYZe/4E/1aVs+kbwi/qPGrqkb
 PdAbeqqUWpkDbgwiR6yj6CVXU8Np+8bvyg+j2Ifg+DiT7bg2Av45cM1
X-Developer-Key: i=minimumlaw@rambler.ru; a=ed25519;
 pk=i0ApWt9Y9H+PQlEAgMFGcUuO62sOAccYMwNok0JTlhg=
X-Endpoint-Received: by B4 Relay for minimumlaw@rambler.ru/20261210 with
 auth_id=1824
X-Original-From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Reply-To: minimumlaw@rambler.ru
Content-Transfer-Encoding: 7bit

From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>

Some clock generators and buffered MCLK lines require slightly more than
1 us after clk_prepare_enable() to deliver the 8 MCLK cycles needed
before I2C access. Retry reading SGTL5000_CHIP_ID with short delays
before failing probe.

Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
---
 sound/soc/codecs/sgtl5000.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/sgtl5000.c b/sound/soc/codecs/sgtl5000.c
index 35df1a8c4c8c..957d77bea616 100644
--- a/sound/soc/codecs/sgtl5000.c
+++ b/sound/soc/codecs/sgtl5000.c
@@ -1621,11 +1621,12 @@ static int sgtl5000_i2c_probe(struct i2c_client *client)
 		goto disable_regs;
 	}
 
-	/* Need 8 clocks before I2C accesses */
-	udelay(1);
-
-	/* read chip information */
-	ret = regmap_read(sgtl5000->regmap, SGTL5000_CHIP_ID, &reg);
+	/* Read chip information; allow extra MCLK cycles to stabilize */
+	value = 10;
+	do {
+		usleep_range(10, 20);
+		ret = regmap_read(sgtl5000->regmap, SGTL5000_CHIP_ID, &reg);
+	} while (ret && --value);
 	if (ret) {
 		dev_err(&client->dev, "Error reading chip id %d\n", ret);
 		goto disable_clk;

---
base-commit: ae2da5a6aa126316260cef770508cd74b287c0c3
change-id: 20261210-sgtl5000-mclk-d5ec05082b1b

Best regards,
-- 
Alex A. Mihaylov <minimumlaw@rambler.ru>


