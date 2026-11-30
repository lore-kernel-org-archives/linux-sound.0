Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073824;
	b=pQfwvoqPlpbmbjo5Ei2GevdVf9Tdk7zwjicDX3HFfxwaow+PCK5LbWlZ4LjhRPRBW3zj
	 8sm3CQFk3N73vcNba19c/LdhJscCS0jmd6SIF0Xg0EZ/7c75bPyfwZ6briLVecgWwbDt+
	 fVXD9hC9cd6geA/+R2A81JieTWlSR5/V3CeXBw6JjwTwfCFjBJirCXaRci4IaPTFpPvI5
	 WcIrWZVVUSs7h1mT74UwvRS5inI4Cyn/B69ec4564AmubnQl2SvuwXpKVBxeRj7vyvCPk
	 0D2FZBU9QledzOzBeruP/ghqvyoboClMFIBOtFm3o4aT9ct4cYIPhsm3KNxG5nLKgzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OJ/t3yJRSO/I8Krm7cGvb9xURXfceDUgpjT74EYPghA=;
	b=HO0vXAyqPPZ/sod+wNeVQPklHbxVil+881Vgl4/+NgoKZTjv/quX8TWJ5SCoKmwNQVLL
	 TEaHExqyCnlOJVBr+RvUrvX7V7SdT4XlSTtJLx4K8IZ+nao8BOtSANYDc6VyfO+rGJ3Tg
	 Ow8uJmyol7btHi26YiWXgxmryK20g4ZETE+7DMUJ+H/brYKR6/qejBEOKrYoGekcqd4GC
	 JuGwhNQUnaPITS2Q8/LSExJf7RUb9w/MJE0Xj0oFknxgMncu3DYxxXr5w87KlthZtpxhl
	 o3zrxnyHt9lHOW68djCgPxwQwNOEp/Cr3VWnY9H2jVSJymzvbtn4Pz9OqvJrN6Qw3pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIEmpOW7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXrcLQfj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA28C60A2604
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA28C60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIEmpOW7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXrcLQfj
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQAGI4082895
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=OJ/t3yJRSO/
	I8Krm7cGvb9xURXfceDUgpjT74EYPghA=; b=IIEmpOW7h2wFnAN7YzuTh74sNIK
	JNynQz0sLDR+uArbpPLWb8NyM1bP2byX/GdblwRdMPT7RyE0Bw4QKoECW+sComTH
	gjPkNWC4mgC9YVTGPWoiTtNvqk7RC3e5p4ps+mZRh4cjt40BW0EuGS42Rb7ceR9J
	RGwqXrxmybEAJoYCB6DVW16somQGhCnAv7PYP25XohNBfA8rTknHEo0XeK90Wcwi
	GAPFKFMZUn6qiJvsAY0SVxz4jNriuhsl/sQryRWkGI5M8PM09tOAk5AbNZYNKcWE
	lrtywTPhMUbLH5IZTWaO47sfXQ1lsh/qjX86AjUAxfzZVh4RNyFgGM9fg/A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98uda8mb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:43 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9308eafb465so2091179085a.2
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073822; x=1796678622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJ/t3yJRSO/I8Krm7cGvb9xURXfceDUgpjT74EYPghA=;
        b=PXrcLQfjcDMgFzytaABgcWPgoTIgkggZgYxlNTro+Exlqwcxa48WN/q0UyqxtW7wI3
         wTQnHujs9w//7xlY8/v03S3S3u7vYMT2/iL48fGuJvNc6kHB9w7MgQ6YFcOKXvkF2jO5
         Fm4Jyj1CfOB4J6bu8bpSS/Lpsr+3WP8ZoFqgIuwEX2allEbotGyRvXc0Jq+BmEFnc86F
         zIcmpVcG6fF8VIZZCK5IsaD6+ZAv/Zki5XSQR/tHlscTHEGkxiiH1IoifooVKzs07wCr
         3HiaXgsYyAdJvgsDnrhzQnjDejkDDXzskJ1IMfmazXnC0h4vBJ+5zCfNXDhyv1KMZqDE
         +iWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073822; x=1796678622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OJ/t3yJRSO/I8Krm7cGvb9xURXfceDUgpjT74EYPghA=;
        b=jWwUzr+VbiMY2FffcQa87sUoWsCbFi9mjmyf5vO/lFkKr/yFq1i1ItvBlmQVT3xvE9
         dSwhz9KDqhVe1uxB0UCCulmtLNX8kMaDGRytu9EyRqVZXQwA7JIKCmoQmVgdDtc3GKlj
         tmySuwcqC3lEnwKbImYl8KLjRfjIYdM7/9Zr9rpcRGXCWrrOc0l+XbmDg7Xvl0lZ3idI
         OvQFEgHJEtALEyAJVWApDGMOna6GkXDPdPBBb0dT/D9YN3UED308OYYYifZZ0uDVl2rU
         zXHDMm6eyszjUyVHXr+plxXE6i/kOOnrdf4sXlDOG/xgfqEcJJq6laTT5yM00XM+fqN0
         QDPA==
X-Forwarded-Encrypted: i=1; AL+hErH6Or/QxslxB/7SB+S03iahw9Y15Ux/UDXlap0eRaCSJ68MsE/t9ofzCPV5DpxyCQZxd1AhClL92QwvkQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8GRZSxNVQrJWZxIvHw+k0/CArRhm2lz3SmyH9rzMZlB7WNmXs2
	Stbq+DfLc7NYJbV4ECbKSvgrWHjelFqQg/ph5Vdyi6iEhTIoYFjvCQaXlLoKxA25TPapZSgS3aK
	g4JjoMV8ORo6cwt+tu1MIrhImmKpktDD4iIXozahY1zpQSufhiOXSLhMwqOr3/lSdVw==
X-Gm-Gg: AZFdTZeALUp0+8dQrFs+PQis4o3fa0zHUWMISMlROkZYIzOM9GqTcc22jcfJik7+vi2
	eRLZu9JBmYYCnOZ0pENjftLZGkIhFMzqCIKRT5YzuJoheaJnM8mYX9AKaDQqvlkyDaAYlK9JcM6
	9vP80EVMEyXlSSXy2ZUuMRZICVf4oOGfRNY/h4S8aFYyGdOpFCARV+zb6Vk1pTtKd0nuDT4EiMQ
	vdAe8B5VI4HHzRRwFl0ybxI7n3xkJJPCbRTH3G4WO3Nbqqz9Kg1auKVPp9oQjMwj4orhBPTnAoy
	AlkrmSP5lzR9AwUH8p8NTDXbo+eO79GgkyTFGu72ER10RYwB9eLODRulPFDd9wVFq3Z/kDvi7cH
	2h4q1v7EqXjQBx3KZqE97JuCavCuOhXZ9SGegwRST5l9tqwo6x2Jao1t+c74yw2eL
X-Received: by 2002:a05:620a:4453:b0:93e:c12c:fbba with SMTP id af79cd13be357-949bab47df4mr6359672285a.71.1796073822044;
        Mon, 30 Nov 2026 13:23:42 -0800 (PST)
X-Received: by 2002:a05:620a:4453:b0:93e:c12c:fbba with SMTP id af79cd13be357-949bab47df4mr6359663885a.71.1796073821479;
        Mon, 30 Nov 2026 13:23:41 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:39 -0800 (PST)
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
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 17/24] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
Date: Mon, 30 Nov 2026 21:22:51 +0000
Message-ID: <20261130212258.7376-18-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX5+97a4/tHdFb
 sTtQ6fhNevDXUCJ2qxsWv7UpRUl3ONuzeztuc6YV+bPzsN+OUfCZZ2Idp8VA9teFpsCDpXll8l1
 aHSwkqqdlzhhS0ABp+N4974KTzBUS4U=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0de95f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX4veEpKlavPSY
 +iLPu6qUrv/lyjZEmc2Iagwa/7p6uhR8bc5PTvPRUV7XwBwdP4g1aIF7L0EKSFAIKxhx7IV8whN
 HrCX39qkXPXxX9I2PBw9JkFO9r8mazYx9m/efuFRLMG0HkoDUQxki1OyJCt0oIUqlETd8D4sF11
 N1K3Z3KSvH1HP28B7S/bBNXwqZZdiWsvAZ7quusSPghagxoRapECCnrywsiGmTThsn5pTW/qKzV
 IHum4PwANUa0kNPCC+TTQ7NEBayvygtD8741k0iroQPMcKGGjBe/lG6wIH+M1jstGJLhhxH65x7
 Dtyt2H6gWxj1uC7mAXnBBajhvAu/1672JLcY4aDPEfgJYKyPRhm+vjIGoAbU7T72nAUQJ07LlAe
 05i18+j2kYzh0i5FNknCsGDqRJ3lgNWe3raz/pnA9jNTkYbvj+O8+tzlSFu82nyK3IlMZxWLHOg
 mrjD0OT3e0fSbAeoyJw==
X-Proofpoint-GUID: fb7COYTns25OXyTR5aBwNQV9KzTuPVNg
X-Proofpoint-ORIG-GUID: fb7COYTns25OXyTR5aBwNQV9KzTuPVNg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

With multi_direction_codecs the speaker protection VI subgraph is
opened with the playback stream's parameters, but the VI module and its
codec DMA source always run at 8 kHz and 32 bits.

Use those for the VI module and the codec DMA source in its subgraph,
and keep the channel count, which follows the number of speakers.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 436d33ea568e..97d8585a287b 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2084,12 +2084,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
 	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
 }
 
+static bool audioreach_sg_contains_sp_vi(const struct audioreach_sub_graph *sg)
+{
+	const struct audioreach_container *c;
+	const struct audioreach_module *m;
+
+	if (!sg)
+		return false;
+
+	list_for_each_entry(c, &sg->container_list, node)
+		list_for_each_entry(m, &c->modules_list, node)
+			if (m->module_id == MODULE_ID_SPEAKER_PROTECTION_VI)
+				return true;
+
+	return false;
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
 {
+	struct audioreach_module_config sp_vi_cfg;
 	int rc;
 
+	/* The VI module and its codec DMA source always run at 8 kHz, S32_LE */
+	if (module->module_id == MODULE_ID_SPEAKER_PROTECTION_VI ||
+	    (module->module_id == MODULE_ID_CODEC_DMA_SOURCE &&
+	     audioreach_sg_contains_sp_vi(module->container ?
+					  module->container->sub_graph : NULL))) {
+		sp_vi_cfg = *cfg;
+		sp_vi_cfg.sample_rate = 8000;
+		sp_vi_cfg.bit_width = 32;
+		sp_vi_cfg.bits_per_sample = 32;
+		cfg = &sp_vi_cfg;
+	}
+
 	switch (module->module_id) {
 	case MODULE_ID_DATA_LOGGING:
 		rc = audioreach_module_enable(graph, module, true);
-- 
2.53.0

