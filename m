Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230141;
	b=RN8Z0o0talkL66x5KOg1br1Ej+yS7wwgx9/IcAcH4of5Pqjnwh2IOuKzh53qF2yYNvR6
	 drAVENhpj7NbMIfXMyFyYPhvFY4nfvldb4z8TELdqXxbQgrHqiR9IooYtVjynapPCLJmh
	 m1QYF2PrNxuvz/lhVHOx26Gny1G6LwjDIU4OJoAuNdzQSRqIEIqDrOi3wvAOkLxU8Oxvh
	 aIdM7BHUucTcPRoo3rNAAZ9IkqQ5szjlKdcMzHSnQ8PKuOJlg0vWTvXgoMhNip6AisGQx
	 92ryKKXc23OHeCWkCV++j/UT+HhVbt0RyJDK4/129f5w7waaoS6j1ZLN9yEicOGhqpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230141;
	h=Received:DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-Id:
	 X-Mailer:MIME-Version:Content-Type:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=I0tt98gVm5AI07JkwBQLjyO+2xKtWJk00gAHta+oqbQ=;
	b=BZIGDvrXXWPYzmVYRE2SSm+aKIcVV6EPATWzAbfNXX3A2sV8FWsDYsNJ50cbLMvrew3B
	 F/2ZzbluJt9925OCZHZfar0zlMVUqiFXEz3z0Q/CExUlKY9jTIYQfBvdJop0YheCUuzQ0
	 jBw51uyxvjou59ODM8Q0Kka09HfTluVfSqHKYv3fYauU+/7/GAIELpB5aWq1kSZ8aoViw
	 6atHyBobvOtKww4MksaBPK/n8p9CGsMaVOpQytJMBSyBuXzMtSYh+aLB60m4w6Bzb+2pn
	 o66b/3lX70rU1dODvq4+yeE/T3dMEwnVmrko0ydmxbgtWrgghaYxKV/1TEyAvQta+PA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNLGx68l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36E7606A33B;
	Mon, 14 Dec 2026 06:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNLGx68l
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230140;
	b=0upQnoHmAQZtJ2d1QVJGfA42urOYQXETU1JKZ2xEZaNVA4Vliz+cd/yUoO7IXWXf0AzU
	 VIWud6m2Ks0n/L53rxNUp+3LrflgpiYO64ESr9Y4IIpkuJ3MWqA3v67YPSLygpF5pIBUc
	 ykaoo4EfKex7nIlfm1D6TGJAm0KWw/dU0qZrPJqhndMYt1UTd8E9uGHznxD7mF5aLsojw
	 1m4g9yRaxrd1mKtkItiymK8Y7UHNCfUAV1BvWGzMzzOU/WYtoxoKrxzxXOT9NzhelpuM5
	 DaOMBinOAWTDICYBKRn7HxUoHX1c7KTll/RwZJTyyO9JruW+yTmrAeUb1ujoWoB9Ztw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230140;
	h=DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-Id:X-Mailer:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=I0tt98gVm5AI07JkwBQLjyO+2xKtWJk00gAHta+oqbQ=;
	b=lcOvW3SqynHtH+wMuOWQ1FXJ+ux5RZU3leYUE0RVSMa49ir6T9LFi4+N9isZKCDe3gd0
	 PU+VA8UL5m6M/B/UasiTmo809B6neqGbjyeN4tVu9GS7ILpqinEjELf5FNE9dyCcK1h8O
	 gg8giDmDYzhqepRYl8cXAqXqIeiY2tYb6ymAbZGbmWtaNBE3pYtmMfxwcfFOQFxqdmOwE
	 jid8wfpPUaP51Iu/JWGyFujEwnBjGFPdYpE/6gvNzDcyixC6I/hHcz6C3MlbwzuBmthUY
	 VZCf6eTl2b95jWF15YPVdv+cjfkZ58hr9vfR6rY+Pufb42P90yfU5i6o5C3wHUSnHEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A0ECC1F00936;
	Mon, 14 Dec 2026 06:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230140;
	bh=I0tt98gVm5AI07JkwBQLjyO+2xKtWJk00gAHta+oqbQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZNLGx68luMfsi8Rdz7ruGLsK3y77v6ZsvVEEwS0OX8+ZPtlDhIOScCDmnxpjir22D
	 4hsZ3GJdQ8ORl1ed+wifzZEeQk8J3cfAAOOuAd0BhhAbDZ7u4hFQRv12IWB6Ss5W9V
	 fq3PLjn08nBMFM2dF6wAz5RK5LBh5rzJkTdDzmCqPT65mBIFtVQoVuxjrSaZgkyfF7
	 CQcbRtVXp8NpVjHHUJK0hPUtpOSdCXXqxUl20fe506Jg7bQNzT1Rz4ggOidIA02mV+
	 zief92rMPilC/xerzu6zz08eueBGLtKDACq9f7JARDifPT3Homx6XjJkHFK7bvZAZD
	 BzJL5zresrmUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2F963539DD;
	Mon, 14 Dec 2026 06:35:39 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 07:35:34 +0100
Subject: [PATCH] ASoC: qcom: audioreach: Support legacy TDM playback
To: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org
Message-Id: <179723013410.3394987.1771092584212065307.audioreach-legacy-tdm@b4>
X-Mailer: b4 0.16.0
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230138; l=9266;
 i=gollusciolorenzo@gmail.com; h=from:subject:message-id;
 bh=AHyeQYf6WvFbBifk3mrhZK+Lxd1PYL03N8rPOG3cUv8=;
 b=KgViwd5mD8OODGVN1PXmiMbDVysE5IG4T+Lr8cyE/vQV3GnbjMwl2hxAGBJOA47xf1maq/2QR
 2uPecExPtuDDxs0+T/VfiO0FV7vQtZZbfMWgWAtNhWIkZeUdyTZ4r9O
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com
Content-Transfer-Encoding: 7bit

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

The OnePlus Pad 3 speaker topology uses MODULE_ID_TDM_SINK for
SECONDARY_TDM_RX_0. AudioReach skips the interface tokens for this
module and leaves the sink unconfigured when preparing the playback
graph.

Reuse the Audio IF parser and read AR_TKN_U32_MODULE_HW_IF_TYPE
to select the legacy sink's LPAIF block. Use the topology's slot
layout and sync source unless the DAI supplies them.

Send the legacy TDM interface configuration, hardware endpoint media
format and frame size factor before preparing the graph.

Link: https://github.com/AudioReach/audioreach-graphservices/blob/95230938e3bd32abb401ad54dd0d8f893d4210b6/spf/api/modules/pcm_tdm_api.h
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
Tested playback on a OnePlus Pad 3 (SM8750, 8ch/48 kHz) with an
out-of-tree S32_LE PCM frontend patch. Also ran host tests
covering 16-bit and 24-bit samples in 32-bit slots and
compile-tested on arm64 and arm.

 sound/soc/qcom/qdsp6/audioreach.c | 125 ++++++++++++++++++++++++++++++
 sound/soc/qcom/qdsp6/audioreach.h |  20 +++++
 sound/soc/qcom/qdsp6/topology.c   |   4 +
 3 files changed, 149 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index d439e2ba3..1d5d232e7 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1,7 +1,10 @@
 // SPDX-License-Identifier: GPL-2.0
 // Copyright (c) 2020, Linaro Limited
 
+#include <linux/bitops.h>
+#include <linux/bits.h>
 #include <linux/kernel.h>
+#include <linux/limits.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
 #include <sound/soc.h>
@@ -152,6 +155,13 @@ struct apm_i2s_module_intf_cfg {
 
 #define APM_I2S_INTF_CFG_PSIZE ALIGN(sizeof(struct apm_i2s_module_intf_cfg), 8)
 
+struct apm_tdm_module_intf_cfg {
+	struct apm_module_param_data param_data;
+	struct param_id_tdm_intf_cfg cfg;
+} __packed;
+
+#define APM_TDM_INTF_CFG_PSIZE ALIGN(sizeof(struct apm_tdm_module_intf_cfg), 8)
+
 struct apm_audio_if_module_intf_cfg {
 	struct apm_module_param_data param_data;
 	struct param_id_audio_if_intf_cfg cfg;
@@ -1054,6 +1064,118 @@ static int audioreach_i2s_set_media_format(struct q6apm_graph *graph,
 	return q6apm_send_cmd_sync(graph->apm, pkt, 0);
 }
 
+static bool audioreach_tdm_valid_width(u32 width)
+{
+	return width == 16 || width == 24 || width == 32;
+}
+
+static int audioreach_tdm_set_media_format(struct q6apm_graph *graph,
+					   const struct audioreach_module *module,
+					   const struct audioreach_module_config *cfg)
+{
+	struct apm_module_frame_size_factor_cfg *fs_cfg;
+	struct apm_tdm_module_intf_cfg *intf_cfg;
+	struct apm_module_hw_ep_mf_cfg *hw_cfg;
+	struct apm_module_param_data *param_data;
+	int ic_sz = APM_TDM_INTF_CFG_PSIZE;
+	int ep_sz = APM_HW_EP_CFG_PSIZE;
+	int fs_sz = APM_FS_CFG_PSIZE;
+	int size = ic_sz + ep_sz + fs_sz;
+	u32 slot_mask = cfg->slot_mask ?: module->slot_mask;
+	u32 slots = cfg->nslots_per_frame ?: module->nslots_per_frame;
+	u32 slot_width = cfg->slot_width ?: module->slot_width;
+	u16 sync_src = module->sync_src;
+	void *p;
+
+	if (cfg->direction != SNDRV_PCM_STREAM_PLAYBACK ||
+	    module->data_format != DATA_FORMAT_FIXED_POINT) {
+		dev_err(graph->dev, "Unsupported TDM sink direction %d or data format %u\n",
+			cfg->direction, module->data_format);
+		return -EINVAL;
+	}
+
+	switch (cfg->fmt & SND_SOC_DAIFMT_CLOCK_PROVIDER_MASK) {
+	case 0:
+		break;
+	case SND_SOC_DAIFMT_BP_FP:
+		sync_src = TDM_SYNC_SRC_INTERNAL;
+		break;
+	case SND_SOC_DAIFMT_BC_FC:
+		sync_src = TDM_SYNC_SRC_EXTERNAL;
+		break;
+	default:
+		dev_err(graph->dev, "Unsupported TDM clock provider in DAI format %#x\n",
+			cfg->fmt);
+		return -EINVAL;
+	}
+
+	/* The legacy interface accepts a 16-bit active mask in a 32-bit field. */
+	if (!slots || slots > TDM_MAX_SLOTS_PER_FRAME || !slot_mask ||
+	    slot_mask > U16_MAX || (slot_mask & ~GENMASK(slots - 1, 0)) ||
+	    hweight32(slot_mask) != cfg->num_channels) {
+		dev_err(graph->dev, "Invalid TDM slot mask %#x for %u slots and %u channels\n",
+			slot_mask, slots, cfg->num_channels);
+		return -EINVAL;
+	}
+
+	if (!audioreach_tdm_valid_width(slot_width) ||
+	    !audioreach_tdm_valid_width(cfg->bit_width) ||
+	    cfg->bit_width > slot_width) {
+		dev_err(graph->dev, "Invalid TDM sample width %u or slot width %u\n",
+			cfg->bit_width, slot_width);
+		return -EINVAL;
+	}
+
+	struct gpr_pkt *pkt __free(kfree) = audioreach_alloc_apm_cmd_pkt(size, APM_CMD_SET_CFG, 0);
+	if (IS_ERR(pkt))
+		return PTR_ERR(pkt);
+
+	p = (void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE;
+	intf_cfg = p;
+
+	param_data = &intf_cfg->param_data;
+	param_data->module_instance_id = module->instance_id;
+	param_data->error_code = 0;
+	param_data->param_id = PARAM_ID_TDM_INTF_CFG;
+	param_data->param_size = sizeof(intf_cfg->cfg);
+
+	intf_cfg->cfg.lpaif_type = cpu_to_le32(module->hw_interface_type);
+	intf_cfg->cfg.intf_idx = cpu_to_le32(module->hw_interface_idx);
+	intf_cfg->cfg.sync_src = cpu_to_le16(sync_src);
+	intf_cfg->cfg.ctrl_data_out_enable = cpu_to_le16(module->ctrl_data_out_enable);
+	intf_cfg->cfg.slot_mask = cpu_to_le32(slot_mask);
+	intf_cfg->cfg.nslots_per_frame = cpu_to_le16(slots);
+	intf_cfg->cfg.slot_width = cpu_to_le16(slot_width);
+	intf_cfg->cfg.sync_mode = cpu_to_le16(module->sync_mode);
+	intf_cfg->cfg.ctrl_invert_sync_pulse = cpu_to_le16(module->ctrl_invert_sync_pulse);
+	intf_cfg->cfg.ctrl_sync_data_delay = cpu_to_le16(module->ctrl_sync_data_delay);
+	intf_cfg->cfg.reserved = 0;
+
+	p += ic_sz;
+	hw_cfg = p;
+	param_data = &hw_cfg->param_data;
+	param_data->module_instance_id = module->instance_id;
+	param_data->error_code = 0;
+	param_data->param_id = PARAM_ID_HW_EP_MF_CFG;
+	param_data->param_size = sizeof(hw_cfg->mf);
+
+	hw_cfg->mf.sample_rate = cfg->sample_rate;
+	hw_cfg->mf.bit_width = cfg->bit_width;
+	hw_cfg->mf.num_channels = cfg->num_channels;
+	hw_cfg->mf.data_format = module->data_format;
+
+	p += ep_sz;
+	fs_cfg = p;
+	param_data = &fs_cfg->param_data;
+	param_data->module_instance_id = module->instance_id;
+	param_data->error_code = 0;
+	param_data->param_id = PARAM_ID_HW_EP_FRAME_SIZE_FACTOR;
+	param_data->param_size = sizeof(fs_cfg->frame_size_factor);
+	fs_cfg->frame_size_factor = 1;
+
+	return q6apm_send_cmd_sync(graph->apm, pkt, 0);
+}
+
 static int audioreach_audio_if_set_media_format(struct q6apm_graph *graph,
 						const struct audioreach_module *module,
 						const struct audioreach_module_config *cfg)
@@ -1477,6 +1599,9 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 	case MODULE_ID_I2S_SINK:
 		rc = audioreach_i2s_set_media_format(graph, module, cfg);
 		break;
+	case MODULE_ID_TDM_SINK:
+		rc = audioreach_tdm_set_media_format(graph, module, cfg);
+		break;
 	case MODULE_ID_WR_SHARED_MEM_EP:
 	case MODULE_ID_SH_MEM_PULL_MODE:
 		rc = audioreach_shmem_set_media_format(graph, module, cfg);
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 542775f49..8554898d7 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -23,6 +23,7 @@ struct q6apm_graph;
 #define MODULE_ID_PLACEHOLDER_DECODER	0x07001009
 #define MODULE_ID_I2S_SINK		0x0700100A
 #define MODULE_ID_I2S_SOURCE		0x0700100B
+#define MODULE_ID_TDM_SINK		0x0700100E
 #define MODULE_ID_SAL			0x07001010
 #define MODULE_ID_MFC			0x07001015
 #define MODULE_ID_DATA_LOGGING		0x0700101A
@@ -547,6 +548,25 @@ struct param_id_i2s_intf_cfg {
 #define PORT_ID_I2S_OUPUT		1
 #define I2S_STACK_SIZE			2048
 
+#define PARAM_ID_TDM_INTF_CFG		0x0800101B
+#define TDM_SYNC_SRC_EXTERNAL		0
+#define TDM_SYNC_SRC_INTERNAL		1
+#define TDM_MAX_SLOTS_PER_FRAME		32
+
+struct param_id_tdm_intf_cfg {
+	__le32 lpaif_type;
+	__le32 intf_idx;
+	__le16 sync_src;
+	__le16 ctrl_data_out_enable;
+	__le32 slot_mask;
+	__le16 nslots_per_frame;
+	__le16 slot_width;
+	__le16 sync_mode;
+	__le16 ctrl_invert_sync_pulse;
+	__le16 ctrl_sync_data_delay;
+	__le16 reserved;
+} __packed;
+
 #define PARAM_ID_AUDIO_IF_INTF_CFG	0x08001B11
 
 /*
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index aa2ab2b05..644dc75bc 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -786,6 +786,9 @@ static int audioreach_widget_audio_if_module_load(struct audioreach_module *mod,
 	while (tkn_count < le32_to_cpu(mod_array->num_elems)) {
 		val = le32_to_cpu(mod_elem->value);
 		switch (le32_to_cpu(mod_elem->token)) {
+		case AR_TKN_U32_MODULE_HW_IF_TYPE:
+			mod->hw_interface_type = val;
+			break;
 		case AR_TKN_U32_MODULE_HW_IF_IDX:
 			mod->hw_interface_idx = val;
 			break;
@@ -924,6 +927,7 @@ static int audioreach_widget_load_buffer(struct snd_soc_component *component,
 	case MODULE_ID_I2S_SOURCE:
 		audioreach_widget_i2s_module_load(mod, mod_array);
 		break;
+	case MODULE_ID_TDM_SINK:
 	case MODULE_ID_AUDIO_IF_SINK:
 	case MODULE_ID_AUDIO_IF_SOURCE:
 		ret = audioreach_widget_audio_if_module_load(mod, mod_array);

base-commit: 3a35055cac29d053ada801c143acba816d07791d
-- 
2.56.1



