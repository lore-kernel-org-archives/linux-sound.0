Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437226;
	b=OU3b05DzSzS7RtCGhGVK+pGZhaJPkC1dd41wcJHDMo7kFPA0hWhIj4IZc/LtCZrCj8Hc
	 6vuca5ls6RLGvEniZdgNNJtjMMvGTGMiumASkBy2eg1EJYuUO71YIBHxRCGQxjTBBaMbn
	 KG8KKrHcINpV9NtNVY26MAAZz8PK/zFlHBvAceZApPD8lWzacKt9a8E03czNK9QKw3jkg
	 TEAtipdTj3MKSMuilrN31avVW7KJKhNdWcS8nBmFTeUhcjObJ9FVBkyVg+QS53Oi25k3o
	 V3qDdbktZHyLubEvVyAYushU7j2Oojc+t9eCy922elwRcF07Oy0zI4lr2M7R5uYgERw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437226;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=mf/N2uzaglHYzevYRUFDIDTWKhUomaItXmsUnq7YGtY=;
	b=Wfj69PQS6+hgCXOzgNCtHBnFw2hRUUmzpmIl+hZRedQfDQfzfUsNK9LdADRE4MlWNWlz
	 HXuRl/nwLeO/fIc4PFNZjOiWWOkJwdfwNM5A25g8x+lF6+50BvWV0frUGh/pZsnA/YFIo
	 awdVYAsI7hbTfxM96TOYCYaWjh6rVQMng5MSUF/ZwXkWmLcGqOgkPYLi6i1Yh0Lb0gq0J
	 EqQDIlQ6pV1DWWHfV9p0j8wJX59B0V0fT5vETpPuWsnLJQTud8ptLDoInqK8/nVXI3f8X
	 sbKYrTClAugjV9d7zeZyT9uFxeJlsPOCTtsojDv4rlxtwTyoGaJFbTIWlzu+zgggIiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivXL4avU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA63606A6B5;
	Wed, 16 Dec 2026 16:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivXL4avU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 669351F01566;
	Wed, 16 Dec 2026 16:07:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437225;
	bh=mf/N2uzaglHYzevYRUFDIDTWKhUomaItXmsUnq7YGtY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ivXL4avUFyTa0w+Ovl/fSU4WHmU+6De5twRMVSF4UGGDuawtwUlyWrCF/HwuCaIJ4
	 wpcby52X9453KRprytQ1RT3LJERQH0Lc5bzSr0ATcaqPeW3/dvGTUFjvYmIB5osyl2
	 Arx0nT/UiLxXyJILSo2nHoPCTNYh2GGhsgG8jDNQR2JxiL9eHITWlwwpVkzXj4Jx5E
	 jovYBDhxgFw82FYB3zvYCvygyeAEJCidBQggZPEueTfe8l1P3iSF82qILusaxRXRj7
	 4uIqLfXsTv0sOOVc8k2w8dpqmilxTgPhOavRZwY8ZAcuVCifEd8b1QNOlhF3hyp9b+
	 /SESy1mDodb6g==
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
Subject: [PATCH v1 4/4] ASoC: audio-iio-aux: Support gain-ranges
Date: Wed, 16 Dec 2026 17:06:10 +0100
Message-ID: <c766b1a7d76514a075efb4a95a8c15c802459703.1797436020.git.chleroy@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8923; i=chleroy@kernel.org; h=from:subject:message-id; bh=beGTXQYcdnMuyyZnuH2VFJxeUGfmoQV4qMyuC4GAdLs=; b=owGbwMvMwCV2d0KB2p7V54MZT6slMWQrbfu36cv2+c13nRsEDj7JLtY82LuVbX/iQ3+HhZLVd /lCfFP/d5SyMIhxMciKKbIc/8+9a0bXl9T8qbv0YeawMoEMYeDiFICJmEgxMtxfMGfKs5yr0Zaf m0wDfnb3896TvCWvuHB37l2Hf35PxZwYGf7n32VfPSUnPXvO/D9zb7Gz/fqxJ+NIoaXEoXUrAh2 LvZkA
X-Developer-Key: i=chleroy@kernel.org; a=openpgp; fpr=10FFE6F8B390DE17ACC2632368A92FEB01B8DD78
Content-Transfer-Encoding: 8bit

Allow the gain associated with IIO raw values to be described through
the optional gain-ranges property.

Use the shared gain range helpers to parse the mapping and expose
controls ordered by increasing gain with dB TLV information. Translate
control indices to raw values on writes and map hardware readback to
the first matching range in gain order.

Check range endpoints against each channel's raw limits and initialise
all channels to the first raw value specified in the property. Reject
channel inversion when gain ranges are present, as the mapping already
defines the direction.

Preserve existing behaviour when gain-ranges is absent.

This work is based on similar work done on simple-amplifier, see
commit 04a1fe8e6582 ("ASoC: dt-bindings: Add support for the GPIOs
driven amplifier") and commit d25e00ecd5c5 ("ASoC: simple-amplifier:
gpio-audio-amp: Add support for gain-ranges")

Signed-off-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
---
 sound/soc/codecs/audio-iio-aux.c | 139 ++++++++++++++++++++++++++++---
 1 file changed, 127 insertions(+), 12 deletions(-)

diff --git a/sound/soc/codecs/audio-iio-aux.c b/sound/soc/codecs/audio-iio-aux.c
index 82dbba56ec61..08339c44f52f 100644
--- a/sound/soc/codecs/audio-iio-aux.c
+++ b/sound/soc/codecs/audio-iio-aux.c
@@ -8,6 +8,7 @@
 
 #include <linux/cleanup.h>
 #include <linux/iio/consumer.h>
+#include <linux/limits.h>
 #include <linux/minmax.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
@@ -16,8 +17,17 @@
 #include <sound/soc.h>
 #include <sound/tlv.h>
 
+#include "gain-ranges.h"
+
+struct audio_iio_aux_ranges {
+	struct snd_soc_gain_ranges table;
+	unsigned int max;
+	int initial_raw;
+};
+
 struct audio_iio_aux_chan {
 	struct iio_channel *iio_chan;
+	const struct audio_iio_aux_ranges *gain_ranges;
 	const char *name;
 	int max;
 	int min;
@@ -26,6 +36,8 @@ struct audio_iio_aux_chan {
 
 struct audio_iio_aux {
 	struct device *dev;
+	struct audio_iio_aux_ranges gain_ranges;
+	unsigned int *tlv;
 	unsigned int num_chans;
 	struct audio_iio_aux_chan chans[]  __counted_by(num_chans);
 };
@@ -37,8 +49,11 @@ static int audio_iio_aux_info_volsw(struct snd_kcontrol *kcontrol,
 
 	uinfo->count = 1;
 	uinfo->value.integer.min = 0;
-	uinfo->value.integer.max = chan->max - chan->min;
-	uinfo->type = (uinfo->value.integer.max == 1) ?
+	if (chan->gain_ranges)
+		uinfo->value.integer.max = chan->gain_ranges->max;
+	else
+		uinfo->value.integer.max = chan->max - chan->min;
+	uinfo->type = (!chan->gain_ranges && uinfo->value.integer.max == 1) ?
 			SNDRV_CTL_ELEM_TYPE_BOOLEAN : SNDRV_CTL_ELEM_TYPE_INTEGER;
 	return 0;
 }
@@ -57,6 +72,27 @@ static int audio_iio_aux_get_volsw(struct snd_kcontrol *kcontrol,
 	if (ret < 0)
 		return ret;
 
+	if (chan->gain_ranges) {
+		const struct snd_soc_gain_ranges *ranges = &chan->gain_ranges->table;
+		unsigned int index = 0;
+		unsigned int i;
+
+		for (i = 0; i < ranges->nb_ranges; i++) {
+			const struct snd_soc_gain_range *range = &ranges->tab_ranges[i];
+
+			if (val >= min(range->min.io_val, range->max.io_val) &&
+			    val <= max(range->min.io_val, range->max.io_val)) {
+				ucontrol->value.integer.value[0] = index +
+					(range->min.io_val <= range->max.io_val ?
+					 val - range->min.io_val :
+					 range->min.io_val - val);
+				return 0;
+			}
+			index += range->nb_points;
+		}
+		return -ERANGE;
+	}
+
 	ucontrol->value.integer.value[0] = val - min;
 	if (invert_range)
 		ucontrol->value.integer.value[0] = max - ucontrol->value.integer.value[0];
@@ -75,15 +111,25 @@ static int audio_iio_aux_put_volsw(struct snd_kcontrol *kcontrol,
 	int ret;
 	int tmp;
 
-	val = ucontrol->value.integer.value[0];
-	if (val < 0)
-		return -EINVAL;
-	if (val > max - min)
-		return -EINVAL;
+	if (chan->gain_ranges) {
+		const struct audio_iio_aux_ranges *ranges = chan->gain_ranges;
+		long index = ucontrol->value.integer.value[0];
 
-	val = val + min;
-	if (invert_range)
-		val = max - val;
+		if (index < 0 || index > ranges->max)
+			return -EINVAL;
+
+		val = snd_soc_gain_ranges_to_value(&ranges->table, index);
+	} else {
+		val = ucontrol->value.integer.value[0];
+		if (val < 0)
+			return -EINVAL;
+		if (val > max - min)
+			return -EINVAL;
+
+		val = val + min;
+		if (invert_range)
+			val = max - val;
+	}
 
 	ret = iio_read_channel_raw(chan->iio_chan, &tmp);
 	if (ret < 0)
@@ -100,7 +146,8 @@ static int audio_iio_aux_put_volsw(struct snd_kcontrol *kcontrol,
 }
 
 static int audio_iio_aux_add_controls(struct snd_soc_component *component,
-				      struct audio_iio_aux_chan *chan)
+				      struct audio_iio_aux_chan *chan,
+				      const unsigned int *tlv)
 {
 	struct snd_kcontrol_new control = {
 		.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
@@ -111,6 +158,12 @@ static int audio_iio_aux_add_controls(struct snd_soc_component *component,
 		.private_value = (unsigned long)chan,
 	};
 
+	if (chan->gain_ranges) {
+		control.access = SNDRV_CTL_ELEM_ACCESS_TLV_READ |
+				 SNDRV_CTL_ELEM_ACCESS_READWRITE;
+		control.tlv.p = tlv;
+	}
+
 	return snd_soc_add_component_controls(component, &control, 1);
 }
 
@@ -170,6 +223,14 @@ static int audio_iio_aux_component_probe(struct snd_soc_component *component)
 	int ret;
 	int i;
 
+	unsigned int *tlv __free(kfree) = NULL;
+
+	if (iio_aux->gain_ranges.table.nb_ranges) {
+		tlv = snd_soc_gain_ranges_alloc_tlv(&iio_aux->gain_ranges.table);
+		if (!tlv)
+			return -ENOMEM;
+	}
+
 	for (i = 0; i < iio_aux->num_chans; i++) {
 		chan = iio_aux->chans + i;
 
@@ -196,15 +257,33 @@ static int audio_iio_aux_component_probe(struct snd_soc_component *component)
 			swap(chan->min, chan->max);
 		}
 
+		if (chan->gain_ranges) {
+			unsigned int j;
+
+			for (j = 0; j < chan->gain_ranges->table.nb_ranges; j++) {
+				const struct snd_soc_gain_range *range =
+					&chan->gain_ranges->table.tab_ranges[j];
+
+				if (range->min.io_val < chan->min ||
+				    range->min.io_val > chan->max ||
+				    range->max.io_val < chan->min ||
+				    range->max.io_val > chan->max)
+					return dev_err_probe(component->dev, -EINVAL,
+							     "chan[%d] %s: gain range outside raw limits\n",
+							     i, chan->name);
+			}
+		}
+
 		/* Set initial value */
 		ret = iio_write_channel_raw(chan->iio_chan,
+					    chan->gain_ranges ? chan->gain_ranges->initial_raw :
 					    chan->is_invert_range ? chan->max : chan->min);
 		if (ret)
 			return dev_err_probe(component->dev, ret,
 					     "chan[%d] %s: Cannot set initial value\n",
 					     i, chan->name);
 
-		ret = audio_iio_aux_add_controls(component, chan);
+		ret = audio_iio_aux_add_controls(component, chan, tlv);
 		if (ret)
 			return ret;
 
@@ -217,13 +296,36 @@ static int audio_iio_aux_component_probe(struct snd_soc_component *component)
 			str_on_off(chan->is_invert_range));
 	}
 
+	iio_aux->tlv = no_free_ptr(tlv);
 	return 0;
 }
 
+static void audio_iio_aux_component_remove(struct snd_soc_component *component)
+{
+	struct audio_iio_aux *iio_aux = snd_soc_component_get_drvdata(component);
+
+	kfree(iio_aux->tlv);
+}
+
 static const struct snd_soc_component_driver audio_iio_aux_component_driver = {
 	.probe = audio_iio_aux_component_probe,
+	.remove = audio_iio_aux_component_remove,
 };
 
+static int audio_iio_aux_parse_gain_ranges(struct device *dev,
+					   struct audio_iio_aux_ranges *ranges)
+{
+	unsigned int initial;
+	int ret;
+
+	ret = snd_soc_gain_ranges_parse(dev, &ranges->table, "gain-ranges",
+					INT_MIN, INT_MAX, &ranges->max, &initial);
+	if (ret)
+		return ret;
+	ranges->initial_raw = snd_soc_gain_ranges_to_value(&ranges->table, initial);
+	return 0;
+}
+
 static int audio_iio_aux_probe(struct platform_device *pdev)
 {
 	struct audio_iio_aux_chan *iio_aux_chan;
@@ -274,10 +376,23 @@ static int audio_iio_aux_probe(struct platform_device *pdev)
 			return dev_err_probe(dev, ret, "failed to read snd-control-invert-range\n");
 	}
 
+	if (device_property_present(dev, "gain-ranges")) {
+		ret = audio_iio_aux_parse_gain_ranges(dev, &iio_aux->gain_ranges);
+		if (ret)
+			return dev_err_probe(dev, ret, "failed to parse gain-ranges\n");
+	}
+
 	for (i = 0; i < iio_aux->num_chans; i++) {
 		iio_aux_chan = iio_aux->chans + i;
 		iio_aux_chan->name = names[i];
 		iio_aux_chan->is_invert_range = invert_ranges[i];
+		if (iio_aux->gain_ranges.table.nb_ranges) {
+			if (iio_aux_chan->is_invert_range)
+				return dev_err_probe(dev, -EINVAL,
+						     "chan[%d] %s: gain-ranges conflicts with inversion\n",
+						     i, iio_aux_chan->name);
+			iio_aux_chan->gain_ranges = &iio_aux->gain_ranges;
+		}
 
 		iio_aux_chan->iio_chan = devm_iio_channel_get(dev, iio_aux_chan->name);
 		if (IS_ERR(iio_aux_chan->iio_chan))
-- 
2.54.0

