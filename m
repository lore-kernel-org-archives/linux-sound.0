Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073819;
	b=esxbtIW2pl9WFkidczkNfd1+59orJCrahK8a+ukFdmpj5qt+xfmQcKsuIbhdGzeGovxm
	 e7U3OtNwMVse3vdvqaBH/7vCCfRJxKp8wm3Q7VnVnNpvtseZzTCuADLJM8YWH6Zr2GCsO
	 j+7CYQ1obqyLB2OYVDbNLRnkaD2g85kP54avChf1xxeveMECR9vqyQChaJbb4ObiRIOyr
	 fSqNan1SBnOOXxkWPrQzCR5C4l+3kCDv9N/+alhVEDf6AvG8ZK8fgCct+rNg6M01ZKWLS
	 hcRRgFcjxk76gSiCPnIsAvhCa2W0N/e2YEgS6GIpCk78+aFgIyM6mBPmcVHooQwiKLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5/FrKsGahA+B1P78BToKPUBey5i8SjbBdB9sdPhe2v4=;
	b=gkqqkzrxQIF0F0onm4osxeFiz1vbTf02llAKVys/wTBeZxeyzz5a8xpJIMpOCxmhPGWJ
	 QAVzv6PbX6JPJosUnswn2uOFYKdlBHD1Eh5NZCtiRA8ALP3b/SKaFSDUYg7FEkeCUdVX1
	 UuiTilc+NKES7i/Y+GdukqY9kk6Gb5b5cU3JlljHSGxfxc/kUHkkVaI2iZytn2ihye+0t
	 1lw+Mwb2j4Xj+ZJMFMe2glnJc+jtzYW0M0ikwffj4NBYuApzsCrH0v0ce/9JT4bmCnytG
	 aAXMSRGLfOWOxGvcWJxMrBhCgVdYb7o992dgraABJh0lZmnvE+xpWDSCM3EsM7WfmDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pGx1sDTr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IP0uTt2d;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B59B606A336
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B59B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pGx1sDTr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IP0uTt2d
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKRBw22034868
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5/FrKsGahA+
	B1P78BToKPUBey5i8SjbBdB9sdPhe2v4=; b=pGx1sDTrFsZxpkzxBaryqUhoMde
	CUouD6dxMmvmI8tfl8u2iG5RreGTKX9tkgePdYxHIvQ1iCZAGE8MCQeJRigdqxqf
	MTdoDgbEfkkNQXXTDyAe6NVJlYGp6KhoQdDK+HEqFd5kN4mB13xdLYrxUJHCI8wQ
	M2iwoP9iwQLWhJfOOEpdP5oiWOOwA4RUzJTZNKuatCQvzHkGH3JeD/xYbecPJhWP
	bUt+zwiMg+la5Xj3tD9bHxHVmEEFNlEv60g4PH2+XxgHWr3SLZXuC3Zt63iTNZgD
	4FEwtIUNqLtXeUD+FyaczdYBDwR0uH7DOSd2UW47a5VssvfjrEBLL2AFhfw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0hky-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:38 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92106c98714so205198606d6.3
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073817; x=1796678617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5/FrKsGahA+B1P78BToKPUBey5i8SjbBdB9sdPhe2v4=;
        b=IP0uTt2dvk5INqQsAbh7rWBNzzKmIfyw2yh0/zWtZz3GZV/b517ax0K2b4qmLDLaeZ
         0BLU36ti7jw3jlbVV0DEfHNLkJ7iePqEESpgxsc5VmDh2GuzllAEh7ed6j4DXqVHNNF6
         gT2efbs6OpVp+LuT02Pr0GUKmlevc3KjW6n6HE77KBjDEZwXMv62l+0y9bpo3pVABQAo
         kq9w2yErhGJJsR9U9W8rmmnaY7P8szRkpzRMUcAhXhEBaqCvTaW7M6tGTakRRPvK5Vt8
         b6Ndze9dudfdaPySY2LW3oLaF/YhN22a4TXhGjADmNcdjel98tkRPpJTeabZJhuKjD/d
         NUTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073817; x=1796678617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5/FrKsGahA+B1P78BToKPUBey5i8SjbBdB9sdPhe2v4=;
        b=n5t0FbpIY2Z28FAHd3N6+Ng+qPw9K3g7JjU+uHkjMNIR7V+KYG+3UwJn0TRvP0Vakj
         FMMtKYH4HeaNBhIIAFw8f/zKsa/sTrYsDm4Q5VnPVPUGAycKQrezHdVO/YeErVGkrVlF
         mAE2RGGalaiNPMheD4Lidxy3FKeExCwxJMYqJr5JJPOjywOt34no3Abx6tIXGdNDkJyI
         /QbQ/F2ZPCswyBkA5MpbnIYBWozcVIcaJJBctsR+ZThpTfPUZz5E7K8wRx4xLDxGCtnQ
         tNwh7dkrRxSFAKhRx5JXdaJuYQVrhOWOgNyHipOZrB9AdBVfRn+g+39K7evy724rQDfg
         XipA==
X-Forwarded-Encrypted: i=1; AL+hErE5wsmFFITLrTjk0tmPWCcD0RWz/v8AqNuBiULxn8Ob1ThEjdyw0xMC65pUXnMHfReY9lHNRmXuUdQf0A==@vger.kernel.org
X-Gm-Message-State: APuU4Z//ehUK07ecC53zqitJWVudbWkx+pBJXFUK9y6MCVUyvDxYa2Ui
	qDoUc0n/y/XaeWQhpYOrPonXSUhbX9TqvaD44fmWwLoOYvmSxtNmuM7kvFN9r+ZLp2Cq89x9oFa
	spO/o9TxxNebJ0GfUUxQ+LpQeCOwtGWTHg/Zexgcp4F24TgnZqahE9150bK7m2SAO0Q==
X-Gm-Gg: AZFdTZe8CLYDf7jI66Lf5RRvfx6BVSzHqgnnFR7a0jrU+Gfa0O9e5/tSqN/mLUgrZ10
	zguL+H7CSz5G3og2DZk7kl88MvMM3Ra6dox3Re2dTxdLhLFMB+2Ptr8X+NjpYLiCDNdn0XX+zhU
	ZPaRx3kyfx14pWv8ReaKcn0OILaYyOtl6aZhaxcmZw4UqbiAPQw7HpmSEXm91cGSGobBlvsLERA
	mvNid9LnmCEhstg2dalqPvnIvlqMnqz0lgFq71xzTbz4uX+8wnDR7Enmgjj+HHzLq3Wd5o9Mi8/
	hAXHDhZiuyz+ua1SkS9BAjjZehGDGszlstUewO+LKhTjcSsEcJ5rWMmYPbmMJ8g2xuH2ihWsma+
	aWrTOtvP4lbEXoY7GvOICe2+UQqL6VusbQMy1Twa/dmVVXHoXuUObrBhpABm9QNMk
X-Received: by 2002:a05:620a:4013:b0:949:5e61:97f with SMTP id af79cd13be357-949bab6e361mr6476634285a.69.1796073817108;
        Mon, 30 Nov 2026 13:23:37 -0800 (PST)
X-Received: by 2002:a05:620a:4013:b0:949:5e61:97f with SMTP id af79cd13be357-949bab6e361mr6476628785a.69.1796073816624;
        Mon, 30 Nov 2026 13:23:36 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:35 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH v3 15/24] ASoC: qcom: audioreach: send static cfg blobs to speaker protection modules
Date: Mon, 30 Nov 2026 21:22:49 +0000
Message-ID: <20261130212258.7376-16-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0de95a cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=OAJap1ZGhMVArrtS6vMA:9 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: zbhw8fK9eoo7E8DsLfrN3AQQBW1LAuhN
X-Proofpoint-GUID: zbhw8fK9eoo7E8DsLfrN3AQQBW1LAuhN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX5mUNJT/fwzzX
 Cy2mnHElSA+MX/0V0nx119vTf/+b/iBdehBCSP69vVmsFBhhW6DmCOuAqDuayBahRnb+wxWcIu/
 TZpNX/9e8LT/spVrX2LAa2Kae5ZldTY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX7Q4Zd+g9pfHa
 2AK8llAQfTw4heorymO9yctts5NvwOcxq7TQnraKtHFf5M7qrSirrP2RgTDtBvSqVWlPXgiOPo5
 xf1xV7w4qlWGsvY/+0RMJv5xftHIaLSK4W3nbI/APa9+sIhHbSqiZ/KIgbS3WP1+2g4HvUJ5sw8
 1NQ2+fCLLKE+NKOUBAQupOx/lt6FYwztTEJeSGPzxN7LS6LqerpxcPa8GFhzz+htK+oztXeb6EQ
 RhcVY8S9iWuMjRVt5LCHxLFTgtB0cREJKL5fwAerLZ0bEdysE8PrME1zGf/nB1M7GK5OaAr5YWR
 tDdheEPlU+0Ng3CM3Qu1TFUe8fc9wY0MRsZxvsKAQk5vxIWP3nukTz1tfvSZyFKlspJPRgR2maY
 hvmmIVQlSXa2yvGAiJN6oIcgWRviCaokAU9GxOlAZbB7/Up4M1DC/foi95mQCfzU50EKn4qf//5
 EgyLGKLSoT/YKLTf4cg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection modules need tuning parameters from the topology
cfg blob, which is never sent to the DSP.

Send it once the module is configured, in small SET_CFG commands split
on parameter boundaries, with each payload padded to 8 bytes as the DSP
expects. Every record is checked against the end of the blob, and a
malformed blob is rejected. A blob not laid out as parameter records is
sent whole.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 139 ++++++++++++++++++++++++++++++
 1 file changed, 139 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 070100627809..436d33ea568e 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1949,6 +1949,141 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	return rc;
 }
 
+/* Keep each SET_CFG small; a larger single parameter is sent on its own */
+#define AR_SP_CFG_MAX_CHUNK_BYTES	512
+
+static int audioreach_speaker_protection_send_chunk(struct q6apm_graph *graph,
+						    const char *tag,
+						    const void *data, int size,
+						    int chunk_idx)
+{
+	int rc;
+
+	struct gpr_pkt *pkt __free(kfree) = audioreach_alloc_apm_cmd_pkt(size, APM_CMD_SET_CFG, 0);
+	if (IS_ERR(pkt))
+		return PTR_ERR(pkt);
+
+	memcpy((void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE, data, size);
+
+	rc = q6apm_send_cmd_sync(graph->apm, pkt, 0);
+	if (rc)
+		dev_err(graph->dev, "%s cfg blob: chunk %d (%d bytes) failed: %d\n",
+			tag, chunk_idx, size, rc);
+	else
+		dev_dbg(graph->dev, "%s cfg blob: chunk %d (%d bytes) sent\n",
+			tag, chunk_idx, size);
+
+	return rc;
+}
+
+/*
+ * Walk the parameter records of a cfg blob. Each starts with the module's
+ * instance id and a param_size, followed by its payload and optional zero
+ * padding; a parameter smaller than a word may come without a payload word.
+ * Each record is checked against the end of the blob. With @dst, the records
+ * are copied there with their payload padded to 8 bytes, as the DSP expects.
+ * Returns the packed size, or -EINVAL if the blob is malformed.
+ */
+static int audioreach_sp_cfg_walk(const u32 *word, u32 num_words, u32 iid,
+				  u32 first, u32 *next, u8 *dst, u32 max_bytes)
+{
+	u32 pos = first, bytes = 0;
+
+	while (pos < num_words) {
+		u32 param_size, payload_words, avail, rec_bytes;
+
+		if (word[pos] != iid || num_words - pos < 4)
+			return -EINVAL;
+
+		param_size = word[pos + 2];
+		avail = (num_words - pos - 4) * sizeof(u32);
+		if (param_size < sizeof(u32) && avail && word[pos + 4] == iid) {
+			payload_words = 0;
+		} else {
+			if (param_size > avail)
+				return -EINVAL;
+			payload_words = DIV_ROUND_UP(param_size, sizeof(u32));
+		}
+
+		rec_bytes = APM_MODULE_PARAM_DATA_SIZE + ALIGN(param_size, 8);
+		if (bytes && bytes + rec_bytes > max_bytes)
+			break;
+
+		if (dst) {
+			memcpy(dst + bytes, &word[pos], APM_MODULE_PARAM_DATA_SIZE);
+			memset(dst + bytes + APM_MODULE_PARAM_DATA_SIZE, 0,
+			       rec_bytes - APM_MODULE_PARAM_DATA_SIZE);
+			memcpy(dst + bytes + APM_MODULE_PARAM_DATA_SIZE, &word[pos + 4],
+			       min(param_size, payload_words * (u32)sizeof(u32)));
+		}
+		bytes += rec_bytes;
+
+		pos += 4 + payload_words;
+		while (pos < num_words && !word[pos])
+			pos++;
+	}
+
+	if (next)
+		*next = pos;
+	return bytes;
+}
+
+static int audioreach_speaker_protection_send_static_cfg(struct q6apm_graph *graph,
+							 const struct audioreach_module *module,
+							 const char *tag)
+{
+	u32 size, num_words, pos = 0;
+	const u32 *word;
+	int total, rc = 0, chunk = 0;
+
+	if (!module->data || !module->data->size)
+		return 0;
+
+	size = le32_to_cpu(module->data->size);
+	word = (const u32 *)module->data->data;
+	num_words = size / sizeof(u32);
+
+	/* Not laid out as parameter records, so send it as the topology built it */
+	if (size % sizeof(u32) || !num_words || word[0] != module->instance_id)
+		return audioreach_speaker_protection_send_chunk(graph, tag, word, size, 0);
+
+	total = audioreach_sp_cfg_walk(word, num_words, module->instance_id, 0,
+				       NULL, NULL, U32_MAX);
+	if (total < 0) {
+		dev_err(graph->dev, "%s cfg blob is malformed\n", tag);
+		return total;
+	}
+
+	u8 *packed __free(kfree) = kmalloc(total, GFP_KERNEL);
+	if (!packed)
+		return -ENOMEM;
+
+	while (pos < num_words && !rc) {
+		int bytes = audioreach_sp_cfg_walk(word, num_words, module->instance_id,
+						   pos, &pos, packed,
+						   AR_SP_CFG_MAX_CHUNK_BYTES);
+		if (bytes <= 0)
+			return bytes ? bytes : -EINVAL;
+
+		rc = audioreach_speaker_protection_send_chunk(graph, tag, packed, bytes,
+							      chunk++);
+	}
+
+	return rc;
+}
+
+static int audioreach_speaker_protection_static_cfg(struct q6apm_graph *graph,
+						    const struct audioreach_module *module)
+{
+	return audioreach_speaker_protection_send_static_cfg(graph, module, "SP");
+}
+
+static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph,
+						       const struct audioreach_module *module)
+{
+	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
@@ -2002,12 +2137,16 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
 		rc = audioreach_speaker_protection(graph, module);
+		if (!rc)
+			rc = audioreach_speaker_protection_static_cfg(graph, module);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION_VI:
 		rc = audioreach_speaker_protection_vi(graph, module, cfg);
+		if (!rc)
+			rc = audioreach_speaker_protection_vi_static_cfg(graph, module);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
-- 
2.53.0

