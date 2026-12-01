Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129314;
	b=N1j7OQUM71dikhgnnFRV0GQLCrvrEnJruCCTEzZu0JTCp8uZyv1aRmmd3vE2a9W0HaPd
	 jJp0YQD7+Skh2qb47X8y1awraFktCWMb3qtGYmd5byxUXgujJzUsBGRw51p1etMjSan87
	 n8k8nj8MWerIEqA8TRtpUnMSJaiOmktldhD3dR8C7Gs2HUWtjyo7iTiWQz09UZpU6DBuj
	 KPdloSNZ9UuEYVp3SmdkEo/sP/D10PgQZ1VuUePAYYnJmaGLKpGBfV4OCij36754k3ZgB
	 CxcUdGP6pnf5SxVgP34vYGaSK++k6+73kk4XAMdFFRLNfh4TTyv0mR1SSAy6PcmmG4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KPql1Y/uLjub4qUnzQs7ehqll5Axn1wQ8vxULh/MEYU=;
	b=w3w5XC52g+EI4NXtTn16sqVogQi4JhTV2Kbckb+/5JYO7RrNuVe/rJLGeBgXjSIR4Yy5
	 ddEw/R9ggQQ5gJH3/JY8A9LBqjXXytkf674X0eHHZlAhQxYP0H1dhnr71gXqa3g2qgzrD
	 6AHiTLurQALoHCW04VOn+HvLaMj3MU7+iIv6EhP4Zpya3oDtI+NjHlm+mWt7SS6e99/qb
	 2q8jmz+NdfqEn2cKc36WDK0NcxfAk7uPtEdfjBLskNnvVS0rGIt0e7unAHfGo8dPI31/o
	 DH1xOHJAJ9IdxvaIbH2MdJI30Hxklm3jBfl6NXC4irF15C9wPf9M7eOIGU8lXpeQ47g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EKRVxCXG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FOSLRFh0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6FBC606BBDE
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6FBC606BBDE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EKRVxCXG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FOSLRFh0
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQALx1722817
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 12:48:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KPql1Y/uLju
	b4qUnzQs7ehqll5Axn1wQ8vxULh/MEYU=; b=EKRVxCXG3FXY7vnzvNGcb1UKfNw
	CdFjrO3ZoKrVKjBzc2vofEaDKgup03dj1NquaI83PnQDj43QUQhzFzTfRI8HM94r
	ZKhbCbFWpyF4QN/UssIXDUs/YL0KJ6/2E8EPsEk01vVd47kdyTvIiTMt7ElSpr76
	Zex2EGCK4djprIRMOvsotc6v0ggf2I6aSoWp6dMWDhqtb00sN3NexuRve++bSgAO
	3StN4x4CCRIVIiwnQVHnqcXJZ5xhJ9KAYzWJC2x11Gfcptgy6co5jXCh6/Pb6aLw
	6iZGJxmkNYqEh5bbZlW2qiQSrHkuz4Gd8adGSgQg4E5VUCAYuCF9r+y24ww==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhfr6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 12:48:32 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949dc497896so1140953885a.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129312; x=1796734112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPql1Y/uLjub4qUnzQs7ehqll5Axn1wQ8vxULh/MEYU=;
        b=FOSLRFh0vuOC6FozK8QR/lruVqClLCcuq+rNw8S5cV886vqAnmwjOCpVqT/8Up/f5p
         qiPllVbfPj0KKm4fpI8X9yXPPpO1AY2FREGxACY+GnlsW5WMckllFdXlvK9QBerFPmTy
         YD94jVynUQBSbH/5oiIW0KzeiqxD3VNrODTnpcoHGDkiThSYU+ZdKZMNAw7+mAnie67e
         FhQRCeg8t1pybnVjcM24/b3a9Nd/3533R4S3tMOxdPDoLzqYsii18zwCnO4UQBvLlv2J
         eJikkBa7hDWIwkUx5bVf/GIR0fUGHYwrKD/MjdzpyLGFDJOsjMWND7f/ExVawLxXao+t
         laaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129312; x=1796734112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KPql1Y/uLjub4qUnzQs7ehqll5Axn1wQ8vxULh/MEYU=;
        b=QT6En7Cc9ylFHuz7bLcAVPpi+hGVWto9oD9W/9h3+qao2c4FuaqCzSA5yfHXYWFeWi
         UwP5UAKdovb9aQI9XNmlqBDzjajRvYwm/73HQWlKIW8m8IX0gIEca+USSVDSCxpMPJnC
         wG2mYp0H2/zV9KkDk/xR3bCJV4Hl/+EYT+985a8++xr/LnCAQqHocRtqjb5+vSLtznaE
         bbYRkhml2476vwV9Q3LhHMn+g7lCtDIcWaMLKlJtPtmerG6x23damT4d3QgScosbo75K
         iWw68MYiKjERCuohpfxVuaMYnpD3KabGKWzTv45ZVB45+FiY48V3nplpN4zkuKdsSDOJ
         6uZA==
X-Forwarded-Encrypted: i=1; AL+hErGRCmstmpFSWbF8Ouus3A1dwCnlyd73N5AHU6e8CVlSNxen+AeUUjjXIgavO/oLRBOzeF+peIK5pdR+5w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8rDZ1r++yfXqM+xKdwPFhfcwFavdqjUL9gp4cJxQZmuoWophfF
	yFIpNYJ3SIAoDipXbBmorjZDV3hWZxW1WZJqVjBswxNKxhXBRHR8q1SRJpzcq4uSg4gUr22z2pu
	JFwWm1EMC3MkBnHmcCGOciabkUtDLM6XNDOJKyugb4RRgrEdAKb2+Nz3noVYDWZnEOA==
X-Gm-Gg: AZFdTZeHNionkT+Ze1+aExfSnpUe2TPxMjifkJsIbPMTtllKafdPve/E6wN47CfBhRC
	EFmGdSLLoSfCQIlqlG/xeFX+WVwlcwHrRzWCxedGN4WV3CI07LL2Erjs8QbSCIWWnAl88I6SYxj
	KIi+rNUb4S4X7h72iyoqBJZ6WfeZss7U7ElZEKVUKq/5BWRGi3q4SN2IVlCIVBHZr5eP+FGFsZ+
	YELLDf9nK7vb6PFQwCD8s/U1ZM4tInKW9O8O1iLZP9jrgnH1YXYlksZ4nkh5hsNc/W3qN7QYgos
	KIgvRepIRE9+n6Ze3EBPmzrvR3fo25HMo4U30cFGM1IIf9rqkEsiQzevaoOwgJLG9+nnZyH8/8E
	Wr7z+c06QlnfxKhFpIQgOy47IadTPVTtxjJI1jSINhiDCrj+lxi4PLphYKSSIE/bs
X-Received: by 2002:a05:620a:46ac:b0:944:3c5:ffd8 with SMTP id af79cd13be357-949ba9f610emr7440083185a.35.1796129311783;
        Tue, 01 Dec 2026 04:48:31 -0800 (PST)
X-Received: by 2002:a05:620a:46ac:b0:944:3c5:ffd8 with SMTP id af79cd13be357-949ba9f610emr7440079085a.35.1796129311281;
        Tue, 01 Dec 2026 04:48:31 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:30 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 17/24] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
Date: Tue,  1 Dec 2026 12:47:46 +0000
Message-ID: <20261201124753.196748-18-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: 0uV9lEjLb-2-zNeHdt_7VMgFDTdgbmBR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX0PnAHyalYlXF
 vHHeHN9hDiVIauAN1ZYs7LGwkX7jmUX+MC/AyZXyt5A+/hSCmE8GgvtiXzCA/Et9l2JDn7YzxWa
 JrGr4mzVsXz1dCri4Mi2qMu6xQgew7rBQk0Tz84gRapERGXDrGux7uyqfgqSD4T/lP5aQ7JwHam
 8HBtfwJ56yIwJFClzHhDtY25PH+XJ+cviwHRM4BoDofpbLsDSg6JIUzEV8YSVXFnCoKjeD5jqNz
 pXD5gGhaus8czx9wg32JgmzAv8ao+kztH3Vi0SQlMyNBmwJO6mNlhphUO6U/kTZwrNJGUeQxx7J
 sFtDRlbWyc+V6u08scC7/hsA1mujlVlk4wNjqf0KXGRiZw1FykMwxY6iLd2lQtb8PQhfiSLrdMg
 6KxmURjhRI5mkvNeYWSLxWG35b5H1VOC9/m9GEcDBCj0BZNRKNCIpc5QLlwUlBBIpOYqCfq4JDY
 3JImb8SbsaGNm8qdYcw==
X-Proofpoint-ORIG-GUID: 0uV9lEjLb-2-zNeHdt_7VMgFDTdgbmBR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXw5yN4nOj6YHE
 OtbZ/0X4z0ENeosEKiJsbtjSOZVyIYmto8lN8FvZaDQyTpazOuZirWwKE2fsiEPN8eUi08CVDFE
 KPgWU6GJyK300xvEMCTko4o9AOMKQLI=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec220 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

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
index 2c1ff8e65b67..42e542f30591 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2058,12 +2058,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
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

