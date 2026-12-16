Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437217;
	b=IUT2mNeXzIjdIiYuk4O/LY9NMBQ/69Qv3RfTR0fYLC4CRdohaK6wo5nww66Wf/mefmLG
	 g8zSGAQgfiicVjeCzCmEfPUorjGrVx+mIjBBkWtE85+Mev8aIrbp+KY3TIXPqoZ+moL+/
	 H5qzlJEK6K4H2gCzltbjb6sdTu3PknhQazK284xrf35rotC+kHKjPEBcBlLk/KxhDC1Ep
	 BO9Vs0WXy4DWnKVn7FnUdRdXXGlCsz9NDRmXalXimGLHkH5Y4MP+ChaT4+gCaihwx/6ER
	 E+wKHduFxi+rbacco+qKlzUdxfSZjtYgLbPAbyTzA0YssIwnyFKBqLTNW9qBPMWSlDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437217;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=YsTR3ExTF/SaciIe3ILM3cqzVQyprd9r+zvFysEZn58=;
	b=uRniwXfD05ENV3wbTMNCp8Ar0eXFWFIR9jdo4ZlNbG8pBLt3vWAAYIvKeB2DjT3V3tcq
	 AmBJQuFfrPBMS9M4X1ni7tP2jfUSavLXi2z73PBgFMa1oBMFtxYcpxYYTcjEsT/iLLxTb
	 PNg7atqFRsnsaWeU1BeFT1KZ5tJqnbdRmJpnILUB99QS6/GJKDCpo/gq8JDHY7vM+tbPH
	 nDZCkyJd/67bpVKFmOFE/3NFVL7LURCjt16V/SzXjVbNSkwdaj9AZXjfQVSOlxbXV+QMf
	 doGDsx6l2HoamzL4pQoVAUY1vhuMyxsLyQFAqR8qaWDIrZG+/MiBCaJEtCYluKUL8IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcpIzt6N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6A4606A33E;
	Wed, 16 Dec 2026 16:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcpIzt6N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5DA61F00936;
	Wed, 16 Dec 2026 16:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437217;
	bh=YsTR3ExTF/SaciIe3ILM3cqzVQyprd9r+zvFysEZn58=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OcpIzt6NzOB2I89/YCRPGIFmfE3zr44mdiT07Q6Di9bEmKNw+NrXkhv1e/EW8CMNS
	 Sg3Kx+jnPslzzAOqYIWVfaRh5boLX/4pE3v6xFSsqIB7vrx/jX5/knhePlfvi8P8TQ
	 Fj6zbPcFd8ZUYFcAEo8HfeYwDg15j02Cw+Eg8TMLCE+63mENsq0/StIr4CXKXeWPQR
	 5e7V1I9hEVYkpCpc4joH/wVIU3ISDpdIDVYTvaNdNutxiR/kFAzN0PgpSZcfFBzTz/
	 GAYwp6+cq1spg1B3PSDpOjQusLxHS8Jk2KeqO26hpCUO0nmvdY3n9iJAe9e/GpcmoC
	 ilf7RmOf7JSzw==
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
To: RAGUENES Jean Noel <jean-noel.raguenes2@cs-soprasteria.com>,
	Herve Codina <herve.codina@bootlin.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v1 2/4] ASoC: codecs: gain-ranges: Support signed I/O values
Date: Wed, 16 Dec 2026 17:06:08 +0100
Message-ID: <e97798743dca7aebb567fa4716efc812037b5a4f.1797436020.git.chleroy@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1797436020.git.chleroy@kernel.org>
References: <cover.1797436020.git.chleroy@kernel.org>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4408; i=chleroy@kernel.org; h=from:subject:message-id; bh=MKEzjq/BiT1hnEhcALEepxI0QazHakPlDuBskMZxMmU=; b=owGbwMvMwCV2d0KB2p7V54MZT6slMWQrbfuXu4K/YF2R3yfjKMO0Q7rvmdNtJ3LPZBBoE5bLZ Pjkezeyo5SFQYyLQVZMkeX4f+5dM7q+pOZP3aUPM4eVCWQIAxenAEyE5xMjw7UN6Sx7Npc7Tru6 YuHG//HtrEteLZ/0Kuje5Loze/Z6ik5l+Cu99u9CsacXZ7nnzTRZ5RMz/bqyR4H8OdnKe7pHXqv Z7OQCAA==
X-Developer-Key: i=chleroy@kernel.org; a=openpgp; fpr=10FFE6F8B390DE17ACC2632368A92FEB01B8DD78
Content-Transfer-Encoding: 8bit

IIO channels can expose negative raw values, whereas the gain range
helpers currently handle unsigned GPIO values only.

Use signed I/O values and accept explicit minimum and maximum bounds.
Update simple-amplifier to retain its existing GPIO bounds.

Use 64-bit intermediates for range lengths, point accumulation and
index-to-value conversion to handle the full signed input domain.
Reject ranges whose point counts cannot be represented by the existing
unsigned fields.

Signed-off-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
---
 sound/soc/codecs/gain-ranges.h      | 25 ++++++++++++-------------
 sound/soc/codecs/simple-amplifier.c |  2 +-
 2 files changed, 13 insertions(+), 14 deletions(-)

diff --git a/sound/soc/codecs/gain-ranges.h b/sound/soc/codecs/gain-ranges.h
index c16909d59f55..739fb1b80950 100644
--- a/sound/soc/codecs/gain-ranges.h
+++ b/sound/soc/codecs/gain-ranges.h
@@ -19,7 +19,7 @@
 #include <sound/tlv.h>
 
 struct snd_soc_gain_point {
-	u32 io_val;
+	int io_val;
 	int gain_db;
 };
 
@@ -74,7 +74,7 @@ static inline int snd_soc_gain_check_new_range(const struct snd_soc_gain_range *
 static inline int snd_soc_gain_ranges_parse(struct device *dev,
 					    struct snd_soc_gain_ranges *ranges,
 					    const char *ranges_property,
-					    unsigned int max_io_val,
+					    int min_io_val, int max_io_val,
 					    unsigned int *kctrl_max,
 					    unsigned int *kctrl_val)
 {
@@ -83,7 +83,6 @@ static inline int snd_soc_gain_ranges_parse(struct device *dev,
 	struct snd_soc_gain_range *range;
 	unsigned int i;
 	int ret;
-	u32 u;
 	s32 s;
 
 	ret = of_property_count_u32_elems(np, ranges_property);
@@ -99,7 +98,7 @@ static inline int snd_soc_gain_ranges_parse(struct device *dev,
 
 	ranges->nb_ranges = ret / 4;
 	/* The worst case is one range per possible I/O value */
-	if (ranges->nb_ranges > max_io_val + 1)
+	if (ranges->nb_ranges > (s64)max_io_val - min_io_val + 1)
 		return -EINVAL;
 
 	ranges->tab_ranges = devm_kzalloc_objs(dev, *ranges->tab_ranges,
@@ -111,24 +110,24 @@ static inline int snd_soc_gain_ranges_parse(struct device *dev,
 	for (i = 0; i < ranges->nb_ranges; i++) {
 		range = &ranges->tab_ranges[i];
 
-		ret = of_property_read_u32_index(np, ranges_property, i * 4, &u);
+		ret = of_property_read_s32_index(np, ranges_property, i * 4, &s);
 		if (ret)
 			return ret;
-		if (u > max_io_val)
+		if (s < min_io_val || s > max_io_val)
 			return -EINVAL;
-		range->min.io_val = u;
+		range->min.io_val = s;
 
 		ret = of_property_read_s32_index(np, ranges_property, i * 4 + 1, &s);
 		if (ret)
 			return ret;
 		range->min.gain_db = s;
 
-		ret = of_property_read_u32_index(np, ranges_property, i * 4 + 2, &u);
+		ret = of_property_read_s32_index(np, ranges_property, i * 4 + 2, &s);
 		if (ret)
 			return ret;
-		if (u > max_io_val)
+		if (s < min_io_val || s > max_io_val)
 			return -EINVAL;
-		range->max.io_val = u;
+		range->max.io_val = s;
 
 		ret = of_property_read_s32_index(np, ranges_property, i * 4 + 3, &s);
 		if (ret)
@@ -173,7 +172,7 @@ static inline int snd_soc_gain_ranges_parse(struct device *dev,
 	return 0;
 }
 
-static inline u32 snd_soc_gain_ranges_to_value(const struct snd_soc_gain_ranges *ranges,
+static inline int snd_soc_gain_ranges_to_value(const struct snd_soc_gain_ranges *ranges,
 					       unsigned int kctrl_val)
 {
 	unsigned int index = kctrl_val;
@@ -184,8 +183,8 @@ static inline u32 snd_soc_gain_ranges_to_value(const struct snd_soc_gain_ranges
 
 		if (index < range->nb_points)
 			return range->min.io_val <= range->max.io_val ?
-			       range->min.io_val + index :
-			       range->min.io_val - index;
+			       (s64)range->min.io_val + index :
+			       (s64)range->min.io_val - index;
 		index -= range->nb_points;
 	}
 
diff --git a/sound/soc/codecs/simple-amplifier.c b/sound/soc/codecs/simple-amplifier.c
index f5969df728e8..4d5417bdeab2 100644
--- a/sound/soc/codecs/simple-amplifier.c
+++ b/sound/soc/codecs/simple-amplifier.c
@@ -546,7 +546,7 @@ static int simple_amp_parse_ranges(struct device *dev,
 	max_gpio_val = (1 << multi->gpios->ndescs) - 1;
 
 	return snd_soc_gain_ranges_parse(dev, &multi->ranges, ranges_property,
-					 max_gpio_val, &multi->kctrl_max,
+					 0, max_gpio_val, &multi->kctrl_max,
 					 &multi->kctrl_val);
 }
 
-- 
2.54.0

