Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590110;
	b=rKHvy6LI7r8XlZpUNauXuPFSkQggLXvlr1V3VsJ5D//hZ7XbnlZyaaFEoFE+KYLy7fue
	 xRIV7QR1yN/lOK92kqwwimjlzMwSH2teYWulO6AvsKtm+bLnujGHH1a5vZ7D7DR4k8ZwI
	 std9xSz0PTqIMIYBhCi0m08LGt2DoPpSqTx2lfzacsHzM7PySSPA+3kdNyVpQKnPFQhjR
	 mXhw8o38VvhloWTHbcDj29r1TNXe3N2mkK3Oe2X5WUv9cZ0K/mwL7PMsE9pKGrzEFHiC6
	 y77QD1/aGdh1g77gSeaAaJ/G12AGrgjwGwS0ld4v+dOzMLslaUR1STZIkuLIiYhG5GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590110;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N9BPenfm/UzW03NV38UDAQYlOzQC1GrjBmIWccGdwoQ=;
	b=wUaPANXY5nniYgzU6no712TSfPgkO71wcpGTR02sw0/8QdMiSm9ySlh5yrlafzumSwBN
	 Ml5DZ4UpWEuduHJ7j9Ka2tjylCiTaJri4P9LDRAklCi5shT21OvoBUCWJPX/z6oPooZif
	 0C2xFZWFTgXDXR5kS19SVf3RMQw8Bk05DjNDeI1SE750YhBpD8WVIFpazuAcp9/Dli4KI
	 8TlnFWkU9tnmuZqoi9AygshBXOkS6Gi7lqKXq7OQhP4juYhBkuAn03iuRQg/6MNE6wVmw
	 qsJZJe4zdXLDcRmG7ASZjG10Hr4rjTLrEDQbMPDbGBBAH1tsyRZBbMEDLfwWltQH5Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eK78EJsP;
	arc=none smtp.remote-ip=95.215.58.134
Received: from out-134.mta1.migadu.com (out-134.mta1.migadu.com [95.215.58.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5727606A682
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 00:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5727606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eK78EJsP
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8JQ8WjKHlfIsMXAs7I2OUk29KRSkkKLhwf30WCCiZ0M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798590108; v=1; x=1799194908;
 b=eK78EJsPdfrEYjbhhqxQhtwaWMgW+TUGd41NwGPBQrm8fayR2tVbLosU1clfHSI/FW9ORAL7
 hk1TSLAvmrKpw+qU/6nXNPR2LxsiOAFeTeo9Y0N9mdfivVZE+xTKDNKTXhmBbQ9Vouvkx+9ffI6
 2w9Dhwix9YSa7LoTYeQgAhxw=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a6875dc68d832e36;
	Wed, 30 Dec 2026 00:21:47 +0000
X-Mizu-Trace-ID: a6875dc68d832e36
X-Migadu-Flow: FLOW_OUT
From: Marco Giunta <marco.giunta@linux.dev>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Tao Xiao <guanlan@awinic.com>,
	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
	Marco Giunta <marco.giunta@linux.dev>,
	linux-sound@vger.kernel.org
Subject: [PATCH 2/5] ASoC: aw88461: look up the Music profile through the profile name list
Date: Wed, 30 Dec 2026 01:21:30 +0100
Message-ID: <20261230002133.21595-3-marco.giunta@linux.dev>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230002133.21595-1-marco.giunta@linux.dev>
References: <20261230002133.21595-1-marco.giunta@linux.dev>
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

aw88461_music_profile() casts the ACF header and branches on its version:
for V1 images it compares the profile names, for the others the profile
IDs against AW88395_PROFILE_MUSIC.

However, the ACF library already provides a uniform view: for non-V1
images, prof_name_list is the static profile name table, indexed by
the profile ID; for V1 images, the IDs are renumbered sequentially, and
prof_name_list holds the profile names in the same order.
In both cases, prof_name_list[prof_desc[i].id] is the name of profile i,
which is also how aw88395 looks up profile names.

Use this lookup for both formats, and drop the header version argument.
Also, drop the redundant ACF header size check:
aw88395_dev_load_acf_check() performs the same check before the image is
parsed.
This way, aw88461 no longer needs to interpret the ACF layout itself.

Signed-off-by: Marco Giunta <marco.giunta@linux.dev>
---
Compile-tested only, as I only own an aw88399-powered device.

 sound/soc/codecs/aw88461.c | 30 +++++++++---------------------
 1 file changed, 9 insertions(+), 21 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 4aef2cb455c1..894e50a67f05 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -357,27 +357,19 @@ static int aw88461_start(struct aw88461 *amp)
 }
 
 /*
- * Pick the Music profile.  V1 ACF images are renumbered sequentially by
- * aw_dev_create_prof_name_list_v1(), so the id is useless there and the name
- * the library built for each entry has to be used instead.
+ * Pick the Music profile by name: for every ACF version, the library
+ * indexes prof_name_list by profile id.
  */
-static int aw88461_music_profile(struct aw_device *aw_dev, u32 hdr_version)
+static int aw88461_music_profile(struct aw_device *aw_dev)
 {
 	struct aw_prof_info *info = &aw_dev->prof_info;
+	const char *name;
 	unsigned int i;
 
-	if (hdr_version == AW88395_CFG_HDR_VER_V1) {
-		for (i = 0; i < info->count; i++) {
-			if (info->prof_name_list[i] &&
-			    !strncasecmp(info->prof_name_list[i], "Music",
-					 PROFILE_STR_MAX))
-				return i;
-		}
-	} else {
-		for (i = 0; i < info->count; i++) {
-			if (info->prof_desc[i].id == AW88395_PROFILE_MUSIC)
-				return i;
-		}
+	for (i = 0; i < info->count; i++) {
+		name = info->prof_name_list[info->prof_desc[i].id];
+		if (name && !strncasecmp(name, "Music", sizeof("Music")))
+			return i;
 	}
 	/* Single-profile images carry no usable name. */
 	if (info->count == 1)
@@ -390,7 +382,6 @@ static int aw88461_load_profile(struct aw88461 *amp)
 	struct aw_device *aw_dev = &amp->aw_dev;
 	const struct firmware *fw __free(firmware) = NULL;
 	struct aw_container *cfg;
-	struct aw_cfg_hdr *hdr;
 	struct aw_sec_data_desc *regs;
 	const char *name;
 	int idx, ret;
@@ -401,8 +392,6 @@ static int aw88461_load_profile(struct aw88461 *amp)
 	ret = request_firmware(&fw, name, aw_dev->dev);
 	if (ret)
 		return ret;
-	if (fw->size < sizeof(struct aw_cfg_hdr))
-		return -EINVAL;
 	if (fw->size > INT_MAX)
 		return -EFBIG;
 	cfg = devm_kzalloc_flex(aw_dev->dev, *cfg, data, fw->size);
@@ -416,8 +405,7 @@ static int aw88461_load_profile(struct aw88461 *amp)
 	ret = aw88395_dev_cfg_load(aw_dev, cfg);
 	if (ret)
 		return ret;
-	hdr = (struct aw_cfg_hdr *)cfg->data;
-	idx = aw88461_music_profile(aw_dev, hdr->hdr_version);
+	idx = aw88461_music_profile(aw_dev);
 	if (idx < 0)
 		return idx;
 	regs = &aw_dev->prof_info.prof_desc[idx].sec_desc[AW88395_DATA_TYPE_REG];
-- 
2.98.0

