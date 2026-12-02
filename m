Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179906;
	b=qesvYQJKXGqCOsSrZSLFH1TJHwLmvpOL4G7RJJx/oWELDvqTqC5ze9ThLpezaZ6VlaXF
	 inC3LsmfZ6EHEQzY8/4a/qaNIdFihMzJBAsePo35tZKF+fxThbNpTV3AFye55M2b5y912
	 WLsDt1xl5SP4hj78TqDzd6eSXDuqraMed+q5lit5Tsh7gSE1h1QZlLrxqJCmdTxFkO3bl
	 U0Y2VIN60KIOCs2AzWTK8npoe487tqDzaVXHAFLxbn/0zIeHcNQ+adJ8WO2SGayThmNad
	 bmSrgdcMy+K3z/K8BXe3YQxJhjZzR28ABl0SDhSxdc24QMTutm0Sys+DcB7UfUVRkqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179906;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=8bTnXR45w/eXieBr7IebFzbWFf2kdk1JXptXPRb/7zM=;
	b=qOZpzw6iela9geKGZK9gjN2hb6Wopax8mk2fB/S0f6TfR7QWd9Esg4T9xPputVodHDr4
	 ccrMKgVxQv2lB5hFyTHxaLYzNesKYtcbwofKlQUE60C7yWHzqcjJE3+6reMN9KYvR6ovK
	 uxNRPeFcqG0dCufKHVv+BaI/ozi1Rb4QFMdA+ajrEDvTVvOK4LZE5PQbKLz3zRzhdgJ6u
	 /h3EnJQGHEhr6QA1fGNJfGFvIi6G+T/WLlJONFJuB9nkQGUjU30XG9/tX/9t7fsxdcp9u
	 iXxQSx4n1sBRdGzKFdhEzrZ3oV9PoXs+0vO7apuDoq1yQzhq8qShqyc+Niy5fjJJuYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=HETMm4cc;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3184B606A31A;
	Wed,  2 Dec 2026 02:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3184B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=HETMm4cc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796179862;
	bh=8bTnXR45w/eXieBr7IebFzbWFf2kdk1JXptXPRb/7zM=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=HETMm4ccy9eRNJldpnw8i8VVoCro07yHuewsujpA8aabUlHk31osieqhCYiwxyeOS
	 Xa6OLqT6HyaB83tKPymOpnjwaLGs4pgE5nf9jkeako27sTzBag+q/lv1YpjHqfTcix
	 RJ92BMDiQeu35xzBsMqaURzvqoUTOKu76+CaHq1k=
X-QQ-mid: zesmtpgz8t1796179846tf3be2d54
X-QQ-Originating-IP: PwYgqjyxB8InTifs6h/vbhEBKlEQMg65liQpS+JztAk=
Received: from PEC004119 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 10:50:44 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 7408237439905636519
EX-QQ-RecipientCnt: 7
From: Haowen Tu <tuhaowen@uniontech.com>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haowen Tu <tuhaowen@uniontech.com>
Subject: [PATCH] ASoC: ak4458: Handle errors when setting TDM slots
Date: Wed,  2 Dec 2026 10:50:42 +0800
Message-ID: <37A15F4FE6EC1867+20261202025042.2663538-1-tuhaowen@uniontech.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:uniontech.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MoXwTY6T4qpUfTzO5Os24PSaLOwlKnau3RCKt2O5nTZxEzLyRC9yYVb2
	Us8UQakXQiZZxjgxhh36rKcfXmbVQ5bJIZ2D4I1OoBG8Fyt+y9PiPoB2NsIwow2f6UtGm8e
	s0h9Wu4R8x8wXAOZWyn6RG2mk8EzWjirDqYRtBpA2KpsT7TwZkl/034Fzag/ScHEd8Kp3dN
	OVbA8cxVlVnZRYeoWdEX/wm+cI+6d0ciz1s7HoyCF7HCvILxI8d5wyfCXrpZaxpwT2bw34M
	1GZ1cgR/zu9uNPGbUFtXAEMlgKYbn7+dnKqDQfYRNsux0JgkHgxxI299vYaMZ3k6PqXrC3u
	paDD9WeKOVCSoCBmeaDsQKbAPZuG7Jq67KOlMSN+3h43vpC+O0/lHH2bDRnDBlX0J6RFBU1
	W0sZR/bMw3IX15nWVFi7xujGy13k/PQHDfE/pHHFfqNchjnzFBjFZXfyK/ZIahwgT5d5BlF
	wsDhGxM/QU4icAYgjAwK3B4bm7OzbfWAp2xO4f6rfiNnL1xL6i5rvdpXlzzWThe9fHPmUJN
	7dI22QRoivVhQPCoCSl9kr6vfqMt8xPKX9rB/OUF3xz4STeGCqOVikLzYiIYfXzyN8KLOdg
	uJ7pIeGoTdDdI33B1DTLex2W64McfjO+SMxjwJBqoe1mH97AZGJ/yoAbN6juNv8gvigKljR
	vTRJD9NXIw49aSeJWLNyPdw3s5VarB3e/CMFp09ilHrRZoT4qvrjdLx7V8O3IqG7eNNj5UN
	cg8APN1Gx9FUEcPbKT2YWj/G7mH83J5SBdFwnoogxJioVEl2lNLWaT/mFbvzHqwm+ttb5Sv
	+wphIShbpzv7GjOJcJWrT3RMz3UCF1hg2DNJdTGDTMnDQSqg1OlkEpCHlDmX4s4z0NtO2tf
	XuGqGNz1PVFEbFHWtSiUmrF/ccbQigRlrGh4km6XIL5aGQDoZkk/h+7ckXGJwL6PXuR77WU
	lv27VexKNHSV8vfcz66WD3AWi1wM6zIYL9X3lapooeNYTKzPYTgKouANNTWNesHKW71RmrU
	7gXWeFUTmwyonrKAsUGnDKrjLlGtTzjfYhImj5scXKzDvTRKXj
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

ak4458_set_tdm_slot() ignores errors when updating the TDM mode
register and records the new slot settings even if the update fails.
The caller can therefore proceed using a frame layout the codec has
not been configured for.

Return the register error and update the stored slot settings only
after a successful update. Use regmap_write_bits() so that retrying
the same settings still writes the register if an earlier bus error
left the new mode in the register cache.

Fixes: 08660086eff9 ("ASoC: ak4458: Add support for AK4458 DAC driver")
Signed-off-by: Haowen Tu <tuhaowen@uniontech.com>
---
 sound/soc/codecs/ak4458.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/ak4458.c b/sound/soc/codecs/ak4458.c
index 11b5e4cc11f8..03f96fdb297f 100644
--- a/sound/soc/codecs/ak4458.c
+++ b/sound/soc/codecs/ak4458.c
@@ -306,9 +306,9 @@ static const struct snd_soc_dapm_route ak4497_intercon[] = {
 
 };
 
-static int ak4458_get_tdm_mode(struct ak4458_priv *ak4458)
+static int ak4458_get_tdm_mode(int slots, int slot_width)
 {
-	switch (ak4458->slots * ak4458->slot_width) {
+	switch (slots * slot_width) {
 	case 128:
 		return 1;
 	case 256:
@@ -440,7 +440,7 @@ static int ak4458_hw_params(struct snd_pcm_substream *substream,
 	 * Enable/disable Daisy Chain if in TDM mode and the number of played
 	 * channels is bigger than the maximum supported number of channels
 	 */
-	dchn = ak4458_get_tdm_mode(ak4458) &&
+	dchn = ak4458_get_tdm_mode(ak4458->slots, ak4458->slot_width) &&
 		(ak4458->fmt == SND_SOC_DAIFMT_DSP_B) &&
 		(channels > channels_max) ? AK4458_DCHAIN_MASK : 0;
 
@@ -549,16 +549,18 @@ static int ak4458_set_tdm_slot(struct snd_soc_dai *dai, unsigned int tx_mask,
 {
 	struct snd_soc_component *component = dai->component;
 	struct ak4458_priv *ak4458 = snd_soc_component_get_drvdata(component);
-	int mode;
+	int mode, ret;
 
-	ak4458->slots = slots;
-	ak4458->slot_width = slot_width;
+	mode = ak4458_get_tdm_mode(slots, slot_width) << AK4458_MODE_SHIFT;
 
-	mode = ak4458_get_tdm_mode(ak4458) << AK4458_MODE_SHIFT;
+	/* A failed write may already have updated the register cache. */
+	ret = regmap_write_bits(ak4458->regmap, AK4458_0A_CONTROL6,
+				AK4458_MODE_MASK, mode);
+	if (ret)
+		return ret;
 
-	snd_soc_component_update_bits(component, AK4458_0A_CONTROL6,
-			    AK4458_MODE_MASK,
-			    mode);
+	ak4458->slots = slots;
+	ak4458->slot_width = slot_width;
 
 	return 0;
 }
-- 
2.50.1

