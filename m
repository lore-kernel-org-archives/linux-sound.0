Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819796;
	b=GKg+a9ForOc8KwD3kgbCZUpd5wt6rTsem2/CUweC1fxkpAX9Gkw50GKm0yrtZTQQorRu
	 118eQIl1kA9BMvdTuz/hK8eSVpURwC6SHbiFuSprGKBg/EUI3p5MlzfsuNqwfVqsg0tbR
	 rK8sh3FCrdVw20I4BR0s7Gdet72ByWfyNGXMJ1mXUITBDcROudaQjSpC+LnMVaX07Mk+z
	 5sQ8fUjuT88Prkb8KFowFC3yBeLCmk3b9Vy2V7+aodPbDeRIXf2ZmEVIzRrhakXhtVJxA
	 /Dfky/bm9aP+PtSByWEE4aVLaszA+T9nlQnMz26xrU6nusU7DvePwBTiBUuR8SSmpAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819796;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1W8lJwHQJeQRkoaWD2LPEXdnqbIFwD5t/jxgsoyGS1Q=;
	b=5d9KDATifM3z0hMyCi2SHxWBSwrtUX8c/PmUVhMjxCOrpJyuEDlCjdzeAttrq7yA/OkN
	 Rd+6izncwxfuAL6KlmL5t9BccJoCE9CcQrsMRz80y2OmZve0Ja7QIh/uL2Fp6hyXi5dO4
	 /x82BnDa10AzGmPyL7bCLR1PMUzUQYX1IN/Hrm0nkSdrucCPGEWIy7DLx4G5p7uSAxxkq
	 TROJkd8X2swwe3onE7Ce2HDvNKfoR+6C6gx44XTAvAi+DYk5OcOS+/e0bImVDG/2r+68T
	 R0SXZIHNkyovJcC3ObQKqu0JHszZ23DKxEGBpIRl1B4KnfUnm2j2qoMpM7XtVHkE9xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n6AgoRU/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121C0606A689;
	Wed,  9 Dec 2026 12:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6AgoRU/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796819795;
	b=ztRDm/H/O+cSVkNuYNqNi9sZ5GmV9GORs2mTE7qO0D0Xnp+OPoJsI4YG+1Tc71sK2Wbb
	 urBcmib+qqFSbBeqPpXu3fqbMQzZYYSqbJPGEdox52kkg2k+/TRoE/0sWqzxxI6qvTB1J
	 fOAGpMGkP7Hl799t1bpX/9BWpcn/RiDuRcY6SVCaGqrJd74L+yx+e6cQcolmEcnzVZPI4
	 Pm7ZnZpXvdMpMLwID+ICkh2b163lFCnjQflEzqFpw3jY6VADKRPru5gQFAVYYyqgPj5P3
	 kelMYwkGrk4y5EpzoBO0ORVBC6bDe0eVJmqJ6WO8YEcLnTOrDymQW8Xtn2RIXUWEOsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819795;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1W8lJwHQJeQRkoaWD2LPEXdnqbIFwD5t/jxgsoyGS1Q=;
	b=WS1C1WJEkYauYB1myjN2SG3Q7E2/wBhhhJYuxAalVOm0krcexWFCmNmQZNntgHH9S89l
	 qkEjuKBcCMXeMaK12Yf/YeQ/6aLjdf1FrVhnmdHT8WGkgZuPi/S35bo3McQYFuiwG3E0/
	 JEIwj6OCWl1MQoV4or2WQMmPNvMu2To40YJl0xrF81MW+FjxKZNngHH8znnUDGqekHt/N
	 Bpnwd2cF8+WtIQM44YetR9/CVunP73V7ijVkFemB0k071ZRDLeAbxpE/BXV4fyEr3ZSK5
	 /9EtEHHIzj0Tnwq0iGjqD79rmnTicMf/fYpTmOJt6Yfv25+puFtbYrQGE3r1uEpQrNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 666F81F00A12;
	Wed,  9 Dec 2026 12:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819795;
	bh=1W8lJwHQJeQRkoaWD2LPEXdnqbIFwD5t/jxgsoyGS1Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n6AgoRU/vDt0ne9EawBq4LjgaSjeYVAzOuCkijQNgGZAIEo7IZoUMkL1ctZLHJI/q
	 iCC4yVKJmOSRCyVowpI+RS1TzFVnYEZgUTROBio1GAfMrWrO6VWfwNv+/tF35t936M
	 tdyUzcbIh3FdOpxnqoCGs1op2XQxLu9kWLulLT9veV1bNkzBuOCuJ0dbCiRnsztsEG
	 q+m57fC1VIgdc3pSk9LP5cr1ABpDTrjl44Kil2h3N7GJVkcXqiF6+6ClMbc4JJhOJM
	 ckVgwr/R5kLczmAZUAkwoRS9MC5qTyz6gpa+cfFMoF6qosLubwRkM7ZWi1/iHvVUIj
	 ECnhDegSqWZyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 569865191B;
	Wed,  9 Dec 2026 12:36:34 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 12:36:35 +0000
Subject: [PATCH v4 5/5] ASoC: Intel: bytcr_wm5102: Disable jack detection
 on exit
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-arizona-jack-remove-v4-5-a4873503303d@gmail.com>
References: <20261209-arizona-jack-remove-v4-0-a4873503303d@gmail.com>
In-Reply-To: <20261209-arizona-jack-remove-v4-0-a4873503303d@gmail.com>
To: broonie@kernel.org, hansg@kernel.org, lgirdwood@gmail.com
Cc: linux-kernel@vger.kernel.org, perex@perex.cz, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
 peter.ujfalusi@linux.intel.com, tiwai@suse.com, 
 kai.vehmanen@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 pierre-louis.bossart@linux.dev, ckeepax@opensource.cirrus.com, 
 cezary.rojewski@intel.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796819791; l=2223;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=Kxd4ERcIodXqaVBA08qgg/YAzmTkgp7aW3gc7n0Cmd8=;
 b=ZJySRjBg5dipzVX/EM4uadnBeZM9eJpyR1gP9/qG9vmL4lNhSaz4BMmOUnhLYEyvRblOOynTm
 +S4QEMAc51WBvEzvUj0PY19JnTk263FM98kqt4p5LzNBeqTE8ErXvri
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

byt_wm5102_init() enables jack detection on the codec with
snd_soc_component_set_jack(), but nothing disables it again. The ASoC
core used to call set_jack(NULL) when removing a component, until
commit 7db53c21b1c3 ("ASoC: core: Remove invalid
snd_soc_component_set_jack call"). Since then the machine driver has to
do it.

For the arizona codecs, jack detection keeps the jack, MICDET and HPDET
interrupts of the MFD requested and reports events to priv->jack. When
the card is unbound, the snd_jack behind priv->jack is freed with it,
and when the machine driver is unbound, priv->jack itself is freed too.
A later plug or unplug event can then report to freed memory.

Add an exit callback to the dai_link that clears the jack again, like
the init callback sets it.

Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
Cc: stable@vger.kernel.org
Suggested-by: Hans de Goede <hansg@kernel.org>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/intel/boards/bytcr_wm5102.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/soc/intel/boards/bytcr_wm5102.c b/sound/soc/intel/boards/bytcr_wm5102.c
index 9bccaccd6a7b..8a93282d2ed7 100644
--- a/sound/soc/intel/boards/bytcr_wm5102.c
+++ b/sound/soc/intel/boards/bytcr_wm5102.c
@@ -375,6 +375,13 @@ static int byt_wm5102_init(struct snd_soc_pcm_runtime *runtime)
 	return 0;
 }
 
+static void byt_wm5102_exit(struct snd_soc_pcm_runtime *runtime)
+{
+	struct snd_soc_component *component = snd_soc_rtd_to_codec(runtime, 0)->component;
+
+	snd_soc_component_set_jack(component, NULL, NULL);
+}
+
 static int byt_wm5102_codec_fixup(struct snd_soc_pcm_runtime *rtd,
 				  struct snd_pcm_hw_params *params)
 {
@@ -490,6 +497,7 @@ static struct snd_soc_dai_link byt_wm5102_dais[] = {
 						| SND_SOC_DAIFMT_CBC_CFC,
 		.be_hw_params_fixup = byt_wm5102_codec_fixup,
 		.init = byt_wm5102_init,
+		.exit = byt_wm5102_exit,
 		SND_SOC_DAILINK_REG(ssp0_port, ssp0_codec, platform),
 	},
 };

-- 
2.34.1


