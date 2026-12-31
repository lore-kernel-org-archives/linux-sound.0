Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798760375;
	b=UhN3G0wGYDc5yN1ePeLpnzR4nu+A0RwS8jSfdF3vm0J1Tp/Vro9rz09vCX2vV9yTUNpn
	 TVuHVPQxk9c0DqwkyFz1fzB3VbnFK6ZPBnhmlDgfFYIXyLd0FpgLDOqxVeE8WNQmTHnsL
	 zNLor05F2OluB5hnP7HUAkPgneFS252oXhkG3Zqjg4dyyD6sD2Rr6AWtTaT9bq9MbTfGl
	 GHoRISjWAMCIHP537mYE+5KOvp2GSk8/EuUyh8y6jjtc8Mgi7OLt5UKemK3KlvXa+RAAw
	 j0z5EVg0HP+bnoW2Pfq7StoXP6C0tiL5xqclGHodkFAnxocJR7NKuo/pT19NNUAjMHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760375;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oNiG6YfQYHlyVaF+hcje9mXhF4a+3+7RkjvW0b1LWnQ=;
	b=MvRiIt87iUrLFR+kmUc0mSUPPD4XrpRs2yTzavHiWF2LQiFDNiVyLLEALnifLtYCOPjG
	 AOWAT3oCmUbsW/UKrTOg9zvvqSAOSrkMTdODpWAX7Ctwrsh61LXYA7orBeHpBQSDHmsoi
	 /f6F3Otszd5IK7d2zFK5g7aFRhXwB7qbNA7Y228KOwKgUAOtXnxn1T+qDdCVb6bhmJNGa
	 ORwjX3QdMJvNXf7+QaPbiPPWB2JxLXRBYRne9Yebu3DN7csakyvJA5yaqrA4tR6PGl5DA
	 C/gJoRR/ZPyKmpoXVexAOJ5fHDNNznZmYHY22mNgDF9ZTrCkVrHKNawWfmPMDUi5jug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpWLEXQP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A5FF606A693;
	Thu, 31 Dec 2026 23:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpWLEXQP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798760375;
	b=Ire1rB76A1qpdnqKaKHvFYjsJXurLRJI3fZsEEZPSwlzDvTNAoBDs7FnWHbBXBTVm6S0
	 +ygDeVJKVaXH6TEds2mFQZ0uOM5Q+FjvlWDWsbeyfJKTRVEFsDKfAZ48ZXb7VN49BUsJd
	 YQStA4+5j1Q7YJi9DmjGZd4nZCdaa5RgDmrf2P0GD57ddXSIV0mp/J/m0hPIxXc2lVaWG
	 f3z0MC5AFjpk5rjW5SfViyaysd2hZGmhefF+1tILBAv/ZbfBycqBSpbr2Ac1D0J74X1ST
	 rFe6ZY6BDxPltBJhoIYrSQzkxYOGVPMHnEFoUbndDPdWgh8qa1QTNxuRnbxegmmVEcg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798760375;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oNiG6YfQYHlyVaF+hcje9mXhF4a+3+7RkjvW0b1LWnQ=;
	b=AteiQk5vnIC0SPuNios5+zXjEhNHA1MhsdeWKjWumQI9VjzmZRnNGrIpE+2/091fhkpG
	 +ISSzRhSgYQDOR7NiftssTcA4RyXzwM9zVHKbBUYfKLSb9MUMJAcZD5z/upRMeoAq5znu
	 xq82thCrwigbbzmVHAug2F5EXuEbdb1Inro4bdcWIUfo/dEeTpT0rFStz9Lp8PkgC2FqW
	 kFcRSBRDp2d7w7/TWkogQvKh9j9syraqY07fAkPFl1I+vP6B5g/BDbHBCpXbpcoTcygJr
	 Er9BVnM51k18zIoWYMFHSDa2T4wf2CLL93S/J0zU491STARYmxgfVOM/7OVmX8NFNdg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A33441F000D1;
	Thu, 31 Dec 2026 23:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798760375;
	bh=oNiG6YfQYHlyVaF+hcje9mXhF4a+3+7RkjvW0b1LWnQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mpWLEXQPYE1xeOgP7x7bKD8X78bEmqD76u6cMZxv80envpc7gPlxE2N0mgPF7Z/tI
	 ZexP88XumDF7ae3DlxOLlUgzyyA6QHQfudR57QZiSqrSSN7DFT95PA5xPoRE6q46Q+
	 xzq+RIiOtN91wTEWWvRaeyIOfwHl84aewcAuJ1n22GXgH+V2cUYZA84oRDJGesUjTZ
	 oTkDa4A96Nw4ds2PNMyf8HeLA/rj1UXBNvVdV7r+eSIO0Yt3DIEeRJ0EDwvmneNy9J
	 MmiXOJ7reyUiKaipAXiDcyQDNWDWb1kqSI7oEEXsIgavPE1JWkBdvH3Nv7r74eoliq
	 Do4zzfy6FQfRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 30A2454F2B;
	Thu, 31 Dec 2026 23:39:34 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 17:39:29 -0600
Subject: [PATCH v2 3/6] ASoC: codecs: aw88166: reduce log spam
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
Message-Id: <20261231-aw88166-cleanup-v2-3-b968f5d8a411@gmail.com>
References: <20261231-aw88166-cleanup-v2-0-b968f5d8a411@gmail.com>
In-Reply-To: <20261231-aw88166-cleanup-v2-0-b968f5d8a411@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Weidong Wang <wangweidong.a@awinic.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Val Packett <val@packett.cool>, Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798760372; l=3313;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=KqL13Y7KL7AQYnik4/fh5GB9pcygM6RyhLx4xKXYr60=;
 b=x6qwxpYW/74+7PEBAoIuPbapFtrnTVVanjCXmDPhrszr8x6A/WxsT5bGb+gwcm4jIU2RVKrho
 w4aRRLcTDk5CQGmV1XxJ1m25P82fV/7HAy0N+3gJXEmVjOa2PzX5wtw
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
Reply-To: webgeek1234@gmail.com
Content-Transfer-Encoding: 7bit

From: Aaron Kling <webgeek1234@gmail.com>

This driver would create a wall of logspam during initialization due to
e.g. the PLL not being ready while waiting for it to stabilize. Change
intermediate dev_err() calls to dev_dbg() to reduce the noise.

Based-on: https://lore.kernel.org/linux-sound/20260529200550.529719-4-val@packett.cool/
Based-on-patch-by: Val Packett <val@packett.cool>
Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
 sound/soc/codecs/aw88166.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/aw88166.c b/sound/soc/codecs/aw88166.c
index 2747f69cdcd79..de80083990911 100644
--- a/sound/soc/codecs/aw88166.c
+++ b/sound/soc/codecs/aw88166.c
@@ -109,7 +109,7 @@ static int aw_dev_get_iis_status(struct aw_device *aw_dev)
 	if (ret)
 		return ret;
 	if ((reg_val & AW88166_BIT_PLL_CHECK) != AW88166_BIT_PLL_CHECK) {
-		dev_err(aw_dev->dev, "check pll lock fail, reg_val:0x%04x", reg_val);
+		dev_dbg(aw_dev->dev, "check pll lock fail, reg_val:0x%04x", reg_val);
 		return -EINVAL;
 	}
 
@@ -123,7 +123,7 @@ static int aw88166_dev_check_pll(struct aw_device *aw_dev)
 	for (i = 0; i < AW88166_DEV_SYSST_CHECK_MAX; i++) {
 		ret = aw_dev_get_iis_status(aw_dev);
 		if (ret) {
-			dev_err(aw_dev->dev, "mode1 iis signal check error");
+			dev_dbg(aw_dev->dev, "mode1 iis signal check error");
 			usleep_range(AW88166_2000_US, AW88166_2000_US + 10);
 		} else {
 			return 0;
@@ -224,7 +224,7 @@ static int aw_dev_check_sysst(struct aw_device *aw_dev)
 			return ret;
 
 		if ((reg_val & (~AW88166_BIT_SYSST_CHECK_MASK) & check_val) != check_val) {
-			dev_err(aw_dev->dev, "check sysst fail, cnt=%d, reg_val=0x%04x, check:0x%x",
+			dev_dbg(aw_dev->dev, "check sysst fail, cnt=%d, reg_val=0x%04x, check:0x%x",
 				i, reg_val, check_val);
 			usleep_range(AW88166_2000_US, AW88166_2000_US + 10);
 		} else {
@@ -757,7 +757,7 @@ static int aw88166_dev_start(struct aw88166 *aw88166)
 
 	ret = aw88166_dev_configure_syspll(aw88166);
 	if (ret) {
-		dev_err(aw_dev->dev, "pll check failed cannot start\n");
+		dev_dbg(aw_dev->dev, "pll check failed\n");
 		goto pll_check_fail;
 	}
 
@@ -768,7 +768,7 @@ static int aw88166_dev_start(struct aw88166 *aw88166)
 	/* check i2s status */
 	ret = aw_dev_check_sysst(aw_dev);
 	if (ret) {
-		dev_err(aw_dev->dev, "sysst check failed\n");
+		dev_dbg(aw_dev->dev, "sysst check failed\n");
 		goto sysst_check_fail;
 	}
 
@@ -1180,10 +1180,11 @@ static void aw88166_start_pa(struct aw88166 *aw88166)
 	for (i = 0; i < AW88166_START_RETRIES; i++) {
 		ret = aw88166_dev_start(aw88166);
 		if (ret) {
-			dev_err(aw88166->aw_pa->dev, "aw88166 device start failed. retry = %d", i);
+			dev_dbg(aw88166->aw_pa->dev,
+				"aw88166 device start failed. cnt:%d, ret:%d", i, ret);
 			ret = aw88166_dev_fw_update(aw88166, AW88166_DSP_FW_UPDATE_ON, true);
 			if (ret) {
-				dev_err(aw88166->aw_pa->dev, "fw update failed");
+				dev_dbg(aw88166->aw_pa->dev, "fw update failed");
 				continue;
 			}
 		} else {
@@ -1191,6 +1192,8 @@ static void aw88166_start_pa(struct aw88166 *aw88166)
 			break;
 		}
 	}
+	if (ret != 0)
+		dev_err(aw88166->aw_pa->dev, "start failure (%d)\n", ret);
 }
 
 static void aw88166_startup_work(struct work_struct *work)

-- 
2.56.1


