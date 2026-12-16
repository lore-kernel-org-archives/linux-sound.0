Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437213;
	b=3jLiP9f1odsFvIdXIaaorn5oEGEgz7zF3PbyQKsm2dlUwUCyY71d4D38oMVOsgdb8/Ab
	 rNMeNbLr6Czqpv/n2Zh7qh4zxPLTqteQbumseLsI1anS+YJhOLPNDhfHh3xEJ4xcuut8B
	 fWFarS6Ey8/cCjPKfXdpl8/XWc3SbGoPMMfND7borJIMVnOjOwdlJktY/vpTEuSU6nnKq
	 faUU5nq2usFraS4THnvpYztMCNPlPUZ57aKimcCXhBREMn1hpcssu4YbIHhLsMHBPaljn
	 bSzI9oTmf189Wyt/3koaPIftD7aW5mnCXNnh6e4cPcf9P5E2flp7JiJh0rRvCHmUPOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437213;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=Ldw/9MiCpDE8+kj708NnELRyRczanPI3kXN2/DoS6wo=;
	b=TVUxD5Qwts9GSUpklItCOkJPDgf7xrgV+D4O6kHw9M5YFghWwBStlORNLxb2n37v0XEx
	 2A3fAMPiqfvj5u6UiUKNrSu65HnJ319zB+JfEKAd93iDB/bnSCTrP0Ow5fRg/aRKv9zfG
	 oEFZ9UCP8gBPUZsWbZZzGYBu+Ms9BbTglIyfjo/PisR64GxvZzT7oFuWF1jaPVwW45IQP
	 k46nxTm0vnF2krzSGUeZIUsEWmcrK8O32yH42J/alwnuSCIKzpm1OhrpmdFJfpRiVcNRZ
	 Lby8Wb4Y8vguKHoYZNEvY6TH81+gWTetNdSlg1rZswaY9Jh9q8g+HS7CnGwfcE9zBrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJ6qlBNF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71AF606A326;
	Wed, 16 Dec 2026 16:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJ6qlBNF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EC411F01568;
	Wed, 16 Dec 2026 16:06:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437213;
	bh=Ldw/9MiCpDE8+kj708NnELRyRczanPI3kXN2/DoS6wo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hJ6qlBNFT/WwyVjqE/j6c5m6UsyWZlBIWYrhBFoqqwYE+/9o502pKxx1OSMIC/Sds
	 vOl8fM+41wTtMRUntiXy1HynDswLdpdWm13ltA3gqJzn/VC2DIffwTqEmqMpFD2Vv6
	 /G+ftSXzBgS8gJJJgEn43mdii3wU2zRuKFHsCs9CuIIOGdmXZ0RUrv9KO0HrEJZnqS
	 ERmeqfKF7B9liAlzpuelb/5flTnphHSvgU0YYCfouEdhE4172rSpFhTPXVgZvgdoOO
	 /6ktKaSgTah42Ij40GdUBMYOUd1NOgWocA2nDvL8Jqqj1uDiX7A3FBYGpZNrd10/1E
	 1/o1Nus1ecLPw==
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
Subject: [PATCH v1 1/4] ASoC: simple-amplifier: Extract reusable gain range helpers
Date: Wed, 16 Dec 2026 17:06:07 +0100
Message-ID: <faaff9c45a0df6bb5c900b25ddc6f9d8824477f5.1797436020.git.chleroy@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=16651; i=chleroy@kernel.org; h=from:subject:message-id; bh=R/AFIHB6WFmW0g6PPrq4M/5+DHVjF9KoFOPW30tIIZM=; b=owGbwMvMwCV2d0KB2p7V54MZT6slMWQrbfu32VjEY63ntK7M46vTbxv85J6Qe2qnP4OvXs3SY wvMPr4M6yhlYRDjYpAVU2Q5/p9714yuL6n5U3fpw8xhZQIZwsDFKQAT+XmUkeGYQLd38FLxdcmF 2/pDqsQFJ4qfi5vGmvn929e9u0RDfHYzMhwPy70vuiG0SeN3mvvDZeeP//dZUcP+/ImN/nSe+fP b3/IDAA==
X-Developer-Key: i=chleroy@kernel.org; a=openpgp; fpr=10FFE6F8B390DE17ACC2632368A92FEB01B8DD78
Content-Transfer-Encoding: 8bit

The gain range handling in simple-amplifier can also be used by
audio-iio-aux.

Move the gain range structures, property parsing, control value
mapping and TLV allocation into gain-ranges.h. Use snd_soc_gain_
prefixes and rename gpio_val to io_val to make them independent
of the underlying I/O interface.

Keep GPIO handling in simple-amplifier and preserve its existing
behaviour and allocation lifetimes.

Signed-off-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
---
 MAINTAINERS                         |   1 +
 sound/soc/codecs/gain-ranges.h      | 226 ++++++++++++++++++++++++++
 sound/soc/codecs/simple-amplifier.c | 243 +---------------------------
 3 files changed, 235 insertions(+), 235 deletions(-)
 create mode 100644 sound/soc/codecs/gain-ranges.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 222b7fc2c3aa..3bb9bbb293c8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26341,6 +26341,7 @@ M:	Herve Codina <herve.codina@bootlin.com>
 L:	linux-sound@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/sound/gpio-audio-amp.yaml
+F:	sound/soc/codecs/gain-ranges.h
 F:	sound/soc/codecs/simple-amplifier.c
 
 SOUND - SOC LAYER / DYNAMIC AUDIO POWER MANAGEMENT (ASoC)
diff --git a/sound/soc/codecs/gain-ranges.h b/sound/soc/codecs/gain-ranges.h
new file mode 100644
index 000000000000..c16909d59f55
--- /dev/null
+++ b/sound/soc/codecs/gain-ranges.h
@@ -0,0 +1,226 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Support for gpio amplifier
+ *   Copyright 2026 CS GROUP France
+ *   Author: Herve Codina <herve.codina@bootlin.com>
+ */
+
+#ifndef __SND_SOC_CODECS_GAIN_RANGES_H
+#define __SND_SOC_CODECS_GAIN_RANGES_H
+
+#include <linux/bug.h>
+#include <linux/errno.h>
+#include <linux/math.h>
+#include <linux/minmax.h>
+#include <linux/of.h>
+#include <linux/slab.h>
+#include <linux/sort.h>
+#include <linux/types.h>
+#include <sound/tlv.h>
+
+struct snd_soc_gain_point {
+	u32 io_val;
+	int gain_db;
+};
+
+struct snd_soc_gain_range {
+	unsigned int nb_points;
+	struct snd_soc_gain_point min;
+	struct snd_soc_gain_point max;
+};
+
+struct snd_soc_gain_ranges {
+	unsigned int nb_ranges;
+	struct snd_soc_gain_range *tab_ranges;
+};
+
+static inline void snd_soc_gain_range_order(struct snd_soc_gain_range *range)
+{
+	if (range->min.gain_db > range->max.gain_db)
+		swap(range->min, range->max);
+}
+
+static inline int snd_soc_gain_range_cmp(const void *a, const void *b)
+{
+	const struct snd_soc_gain_range *ra = a, *rb = b;
+
+	/* Ranges a and b don't overlap. This has been already checked */
+	return ra->min.gain_db - rb->max.gain_db;
+}
+
+static inline int snd_soc_gain_check_new_range(const struct snd_soc_gain_range *new_range,
+					       const struct snd_soc_gain_range *tab_ranges,
+					       unsigned int nb_ranges)
+{
+	unsigned int i;
+
+	for (i = 0; i < nb_ranges; i++) {
+		/* Check for range overlaps */
+		if (new_range->min.gain_db >= tab_ranges[i].min.gain_db &&
+		    new_range->min.gain_db <= tab_ranges[i].max.gain_db)
+			return -EINVAL;
+
+		if (new_range->max.gain_db >= tab_ranges[i].min.gain_db &&
+		    new_range->max.gain_db <= tab_ranges[i].max.gain_db)
+			return -EINVAL;
+
+		if (new_range->min.gain_db <= tab_ranges[i].min.gain_db &&
+		    new_range->max.gain_db >= tab_ranges[i].max.gain_db)
+			return -EINVAL;
+	}
+	return 0;
+}
+
+static inline int snd_soc_gain_ranges_parse(struct device *dev,
+					    struct snd_soc_gain_ranges *ranges,
+					    const char *ranges_property,
+					    unsigned int max_io_val,
+					    unsigned int *kctrl_max,
+					    unsigned int *kctrl_val)
+{
+	struct device_node *np = dev->of_node;
+	struct snd_soc_gain_point first_point;
+	struct snd_soc_gain_range *range;
+	unsigned int i;
+	int ret;
+	u32 u;
+	s32 s;
+
+	ret = of_property_count_u32_elems(np, ranges_property);
+	if (ret < 0)
+		return ret;
+
+	/* The ranges array cannot be empty */
+	if (ret == 0)
+		return -EINVAL;
+	/* One range is composed of two (I/O value, gain) points. */
+	if (ret % 4)
+		return -EINVAL;
+
+	ranges->nb_ranges = ret / 4;
+	/* The worst case is one range per possible I/O value */
+	if (ranges->nb_ranges > max_io_val + 1)
+		return -EINVAL;
+
+	ranges->tab_ranges = devm_kzalloc_objs(dev, *ranges->tab_ranges,
+					       ranges->nb_ranges);
+	if (!ranges->tab_ranges)
+		return -ENOMEM;
+
+	*kctrl_max = 0;
+	for (i = 0; i < ranges->nb_ranges; i++) {
+		range = &ranges->tab_ranges[i];
+
+		ret = of_property_read_u32_index(np, ranges_property, i * 4, &u);
+		if (ret)
+			return ret;
+		if (u > max_io_val)
+			return -EINVAL;
+		range->min.io_val = u;
+
+		ret = of_property_read_s32_index(np, ranges_property, i * 4 + 1, &s);
+		if (ret)
+			return ret;
+		range->min.gain_db = s;
+
+		ret = of_property_read_u32_index(np, ranges_property, i * 4 + 2, &u);
+		if (ret)
+			return ret;
+		if (u > max_io_val)
+			return -EINVAL;
+		range->max.io_val = u;
+
+		ret = of_property_read_s32_index(np, ranges_property, i * 4 + 3, &s);
+		if (ret)
+			return ret;
+		range->max.gain_db = s;
+
+		if (i == 0)
+			first_point = range->min;
+
+		snd_soc_gain_range_order(range);
+
+		ret = snd_soc_gain_check_new_range(range, ranges->tab_ranges, i);
+		if (ret)
+			return ret;
+
+		range->nb_points = abs_diff(range->min.io_val, range->max.io_val) + 1;
+		*kctrl_max += range->nb_points;
+	}
+	*kctrl_max -= 1;
+
+	sort(ranges->tab_ranges, ranges->nb_ranges, sizeof(*ranges->tab_ranges),
+	     snd_soc_gain_range_cmp, NULL);
+
+	/* Keep the first point in the property as the initial gain. */
+	*kctrl_val = 0;
+	for (i = 0; i < ranges->nb_ranges; i++) {
+		range = &ranges->tab_ranges[i];
+
+		if (range->min.io_val == first_point.io_val &&
+		    range->min.gain_db == first_point.gain_db)
+			break;
+
+		*kctrl_val += range->nb_points;
+
+		if (range->max.io_val == first_point.io_val &&
+		    range->max.gain_db == first_point.gain_db) {
+			(*kctrl_val)--;
+			break;
+		}
+	}
+
+	return 0;
+}
+
+static inline u32 snd_soc_gain_ranges_to_value(const struct snd_soc_gain_ranges *ranges,
+					       unsigned int kctrl_val)
+{
+	unsigned int index = kctrl_val;
+	unsigned int i;
+
+	for (i = 0; i < ranges->nb_ranges; i++) {
+		const struct snd_soc_gain_range *range = &ranges->tab_ranges[i];
+
+		if (index < range->nb_points)
+			return range->min.io_val <= range->max.io_val ?
+			       range->min.io_val + index :
+			       range->min.io_val - index;
+		index -= range->nb_points;
+	}
+
+	WARN(1, "kctrl_val %u out of ranges\n", kctrl_val);
+	return ranges->tab_ranges[ranges->nb_ranges - 1].max.io_val;
+}
+
+static inline unsigned int *
+snd_soc_gain_ranges_alloc_tlv(const struct snd_soc_gain_ranges *ranges)
+{
+	unsigned int index = 0;
+	unsigned int *tlv;
+	unsigned int *t;
+	unsigned int i;
+
+	tlv = kzalloc_objs(*tlv, 2 + ranges->nb_ranges * 6);
+	if (!tlv)
+		return NULL;
+
+	t = tlv;
+	*t++ = SNDRV_CTL_TLVT_DB_RANGE;
+	*t++ = ranges->nb_ranges * 6 * sizeof(*tlv);
+	for (i = 0; i < ranges->nb_ranges; i++) {
+		const struct snd_soc_gain_range *range = &ranges->tab_ranges[i];
+
+		*t++ = index;
+		index += range->nb_points;
+		*t++ = index - 1;
+		*t++ = SNDRV_CTL_TLVT_DB_MINMAX;
+		*t++ = 2 * sizeof(*tlv);
+		*t++ = range->min.gain_db;
+		*t++ = range->max.gain_db;
+	}
+
+	return tlv;
+}
+
+#endif /* __SND_SOC_CODECS_GAIN_RANGES_H */
diff --git a/sound/soc/codecs/simple-amplifier.c b/sound/soc/codecs/simple-amplifier.c
index 0df04c6cf386..f5969df728e8 100644
--- a/sound/soc/codecs/simple-amplifier.c
+++ b/sound/soc/codecs/simple-amplifier.c
@@ -12,15 +12,14 @@
 #include <linux/bitmap.h>
 #include <linux/bits.h>
 #include <linux/gpio/consumer.h>
-#include <linux/math.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
 #include <linux/slab.h>
 #include <sound/soc.h>
-#include <linux/sort.h>
-#include <sound/tlv.h>
+
+#include "gain-ranges.h"
 
 struct simple_amp_single {
 	struct gpio_desc *gpio;
@@ -29,22 +28,6 @@ struct simple_amp_single {
 	const char *control_name;
 };
 
-struct simple_amp_point {
-	u32 gpio_val;
-	int gain_db;
-};
-
-struct simple_amp_range {
-	unsigned int nb_points;
-	struct simple_amp_point min;
-	struct simple_amp_point max;
-};
-
-struct simple_amp_ranges {
-	unsigned int nb_ranges;
-	struct simple_amp_range *tab_ranges;
-};
-
 struct simple_amp_labels {
 	unsigned int nb_labels;
 	const char **tab_labels;
@@ -64,7 +47,7 @@ struct simple_amp_multi {
 	unsigned int *tlv_array;
 	enum simple_amp_mode mode;
 	union {
-		struct simple_amp_ranges ranges;
+		struct snd_soc_gain_ranges ranges;
 		struct simple_amp_labels labels;
 	};
 };
@@ -237,32 +220,6 @@ static int simple_amp_single_add_kcontrol(struct snd_soc_component *component,
 	return snd_soc_add_component_controls(component, &control, 1);
 }
 
-static u32 simple_amp_multi_ranges_kctrl_to_gpio(u32 kctrl_val,
-						 struct simple_amp_ranges *ranges)
-{
-	struct simple_amp_range *range;
-	u32 index = kctrl_val;
-	unsigned int i;
-
-	for (i = 0; i < ranges->nb_ranges; i++) {
-		range = &ranges->tab_ranges[i];
-
-		if (index < range->nb_points)
-			return (range->max.gpio_val >= range->min.gpio_val) ?
-				range->min.gpio_val + index :
-				range->min.gpio_val - index;
-
-		index -= range->nb_points;
-	}
-
-	/*
-	 * Given index out of possible ranges. This is shouldn't happen.
-	 * Signal the issue and return the maximum value
-	 */
-	WARN(1, "kctrl_val %u out of ranges\n", kctrl_val);
-	return ranges->tab_ranges[ranges->nb_ranges - 1].max.gpio_val;
-}
-
 static int simple_amp_multi_kctrl_write_gpios(struct simple_amp_multi *multi,
 					      u32 kctrl_val)
 {
@@ -273,8 +230,7 @@ static int simple_amp_multi_kctrl_write_gpios(struct simple_amp_multi *multi,
 		return -EINVAL;
 
 	if (multi->mode == SIMPLE_AMP_MODE_RANGES)
-		gpio_val = simple_amp_multi_ranges_kctrl_to_gpio(kctrl_val,
-								 &multi->ranges);
+		gpio_val = snd_soc_gain_ranges_to_value(&multi->ranges, kctrl_val);
 	else
 		gpio_val = kctrl_val;
 
@@ -364,38 +320,6 @@ static int simple_amp_multi_kctrl_enum_put(struct snd_kcontrol *kcontrol,
 	return 1; /* The value changed */
 }
 
-static unsigned int *simple_amp_alloc_tlv_ranges(const struct simple_amp_ranges *ranges)
-{
-	unsigned int index;
-	unsigned int *tlv;
-	unsigned int *t;
-	unsigned int i;
-
-	tlv = kzalloc_objs(*tlv, 2 + ranges->nb_ranges * 6);
-	if (!tlv)
-		return NULL;
-
-	t = tlv;
-
-	/* Fill first TLV */
-	*t++ = SNDRV_CTL_TLVT_DB_RANGE; /* Tag */
-	*t++ = ranges->nb_ranges * 6 * sizeof(*tlv); /* Len */
-	/* Ranges are sorted from lower to higher value */
-	index = 0;
-	for (i = 0; i < ranges->nb_ranges; i++) {
-		/* Fill range item i */
-		*t++ = index;  /* min */
-		index += ranges->tab_ranges[i].nb_points;
-		*t++ = index - 1;  /* max */
-		*t++ = SNDRV_CTL_TLVT_DB_MINMAX; /* Tag */
-		*t++ = 2 * sizeof(*tlv); /* Len */
-		*t++ = ranges->tab_ranges[i].min.gain_db; /* min_dB */
-		*t++ = ranges->tab_ranges[i].max.gain_db; /* max_dB */
-	}
-
-	return tlv;
-}
-
 static int simple_amp_multi_add_kcontrol(struct snd_soc_component *component,
 					 struct simple_amp_multi *multi)
 {
@@ -411,7 +335,7 @@ static int simple_amp_multi_add_kcontrol(struct snd_soc_component *component,
 
 	switch (multi->mode) {
 	case SIMPLE_AMP_MODE_RANGES:
-		multi->tlv_array = simple_amp_alloc_tlv_ranges(&multi->ranges);
+		multi->tlv_array = snd_soc_gain_ranges_alloc_tlv(&multi->ranges);
 		if (!multi->tlv_array)
 			return -ENOMEM;
 
@@ -613,168 +537,17 @@ static int simple_amp_parse_single_gpio(struct device *dev,
 	return 0;
 }
 
-static int simple_amp_cmp_ranges(const void *a, const void *b)
-{
-	const struct simple_amp_range *a_range = a;
-	const struct simple_amp_range *b_range = b;
-
-	/* Ranges a and b don't overlap. This has been already checked */
-
-	return a_range->min.gain_db - b_range->max.gain_db;
-}
-
-static int simple_amp_check_new_range(const struct simple_amp_range *new_range,
-				      const struct simple_amp_range *tab_ranges,
-				      unsigned int nb_ranges)
-{
-	unsigned int i;
-
-	for (i = 0; i < nb_ranges; i++) {
-		/* Check for range overlaps */
-		if (new_range->min.gain_db >= tab_ranges[i].min.gain_db &&
-		    new_range->min.gain_db <= tab_ranges[i].max.gain_db)
-			return -EINVAL;
-
-		if (new_range->max.gain_db >= tab_ranges[i].min.gain_db &&
-		    new_range->max.gain_db <= tab_ranges[i].max.gain_db)
-			return -EINVAL;
-
-		if (new_range->min.gain_db <= tab_ranges[i].min.gain_db &&
-		    new_range->max.gain_db >= tab_ranges[i].max.gain_db)
-			return -EINVAL;
-	}
-	return 0;
-}
-
 static int simple_amp_parse_ranges(struct device *dev,
 				   struct simple_amp_multi *multi,
 				   const char *ranges_property)
 {
-	struct simple_amp_ranges *ranges = &multi->ranges;
-	struct simple_amp_range *range;
-	struct device_node *np = dev->of_node;
-	struct simple_amp_point first_point;
 	unsigned int max_gpio_val;
-	unsigned int i;
-	int ret;
-	u32 u;
-	s32 s;
 
 	max_gpio_val = (1 << multi->gpios->ndescs) - 1;
 
-	ret = of_property_count_u32_elems(np, ranges_property);
-	if (ret < 0)
-		return ret;
-
-	/* The ranges array cannot be empty */
-	if (ret == 0)
-		return -EINVAL;
-	/*
-	 * One range item is composed of 2 points and each point is composed of
-	 * 2 values.
-	 */
-	if (ret % 4)
-		return -EINVAL;
-
-	ranges->nb_ranges = ret / 4;
-
-	/* The worst case is one range per possible gpio value */
-	if (ranges->nb_ranges > max_gpio_val + 1)
-		return -EINVAL;
-
-	ranges->tab_ranges = devm_kzalloc_objs(dev, *ranges->tab_ranges,
-					       ranges->nb_ranges);
-	if (!ranges->tab_ranges)
-		return -ENOMEM;
-
-	multi->kctrl_max = 0;
-	for (i = 0; i < ranges->nb_ranges; i++) {
-		range = &ranges->tab_ranges[i];
-
-		/* First gpios value */
-		ret = of_property_read_u32_index(np, ranges_property, i * 4, &u);
-		if (ret)
-			return ret;
-		if (u > max_gpio_val)
-			return -EINVAL;
-
-		range->min.gpio_val = u;
-
-		/* First Gain value */
-		ret = of_property_read_s32_index(np, ranges_property, i * 4 + 1, &s);
-		if (ret)
-			return ret;
-
-		range->min.gain_db = s;
-
-		/* Second gpios value */
-		ret = of_property_read_u32_index(np, ranges_property, i * 4 + 2, &u);
-		if (ret)
-			return ret;
-		if (u > max_gpio_val)
-			return -EINVAL;
-
-		range->max.gpio_val = u;
-
-		/* Second Gain value */
-		ret = of_property_read_s32_index(np, ranges_property, i * 4 + 3, &s);
-		if (ret)
-			return ret;
-
-		range->max.gain_db = s;
-
-		/* Save the first point for later usage */
-		if (i == 0)
-			first_point = range->min;
-
-		/* Fix min and max if needed */
-		if (range->min.gain_db > range->max.gain_db)
-			swap(range->min, range->max);
-
-		ret = simple_amp_check_new_range(range, ranges->tab_ranges, i);
-		if (ret)
-			return ret;
-
-		range->nb_points = abs_diff(range->min.gpio_val,
-					    range->max.gpio_val) + 1;
-
-		multi->kctrl_max += range->nb_points;
-	}
-
-	multi->kctrl_max -= 1;
-
-	/* Sort the tab_range array by gain_db value */
-	sort(ranges->tab_ranges, ranges->nb_ranges, sizeof(*ranges->tab_ranges),
-	     simple_amp_cmp_ranges, NULL);
-
-	/*
-	 * multi->kctrl_val is the index in tab_ranges.
-	 *
-	 * Choose to have the initial amplification value set to the first point
-	 * available in the first range available in the tab_ranges array before
-	 * sorting.
-	 *
-	 * This first point has been identified before sorting. Search for it in
-	 * the sorted array in order to set the multi->kctrl_val initial value.
-	 */
-	multi->kctrl_val = 0;
-	for (i = 0; i < ranges->nb_ranges; i++) {
-		range = &ranges->tab_ranges[i];
-
-		if (range->min.gpio_val == first_point.gpio_val &&
-		    range->min.gain_db == first_point.gain_db)
-			break;
-
-		multi->kctrl_val += range->nb_points;
-
-		if (range->max.gpio_val == first_point.gpio_val &&
-		    range->max.gain_db == first_point.gain_db) {
-			multi->kctrl_val--;
-			break;
-		}
-	}
-
-	return 0;
+	return snd_soc_gain_ranges_parse(dev, &multi->ranges, ranges_property,
+					 max_gpio_val, &multi->kctrl_max,
+					 &multi->kctrl_val);
 }
 
 static int simple_amp_parse_labels(struct device *dev,
-- 
2.54.0

