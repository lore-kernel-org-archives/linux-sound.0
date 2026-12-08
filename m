Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737557;
	b=Amf7u2FGFGa25mSg5qW2rCFsXHI1eCYcpMY/YfkoqfmhdmSgd+PXZZXiUrvPkcatdXg6
	 tbu+cuMt1KEfSvOYWkw87kmo8oM6twrXIdxLYJd+kkYa53Olh3yzxYJ1StC7C2B2gFUFj
	 Lt4hpEjj8pbpjSUvXhrXJ0hnVFSPrXl4k9TMxwSBMhboj0R0gNA2QLq6XCVW/ZOKJ3Spx
	 xq1emupsC4cUULarNxw5OfcUNdoWWhWyJ6eTV+4IGOHok+6B3HTUdO/PQOqywKz0fAcHL
	 3uJMjfrr38QuDCwiUmtG/NZJsx1AOazcp1NbzBBgCNUFRUkZjQsZD930oIoHY2XnnbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EHGi1jqYcp86K1TkHH+57OMRbzgsQRiWUOOz7U6gCqs=;
	b=pRkm4Zkr1381Q11hS+CgXrVn4nddKbvV9rkPhHH+SusVumEUGUTSnM7BC4N41q7erCz1
	 h66KRApTIQxJwl3g52whP9nUG1FNhtj76JWnfjcHIdaluzaMlUOtLPmgg+3FUK5OW7yVi
	 4DIPWPCBoxOQecDzIkxzfb4FmNwUiY4dQTm12DVzW1OWpnT5UCULiLnZGQtJFE9nX+Vxu
	 vH/TrHK2WGiEbbq+0kQbQKz/Abv3fJsfvtB1fX43kcmNrewh6/I1PUNVID7Bx6wH5gz3h
	 wOAiuEuMtJdi1ZXI+LY2kz6blRJ6dL/6CJPbFqAXgDTuwWT3o0KTgm9oVfGlhsCUfDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ze6r/Ln0";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K9AO0SBM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6421606A32F
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 13:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6421606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ze6r/Ln0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K9AO0SBM
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBH441766315
	for <linux-sound@vger.kernel.org>; Tue, 8 Dec 2026 13:45:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=EHGi1jqYcp86K1TkHH+57OMRbzgsQRiWUOO
	z7U6gCqs=; b=Ze6r/Ln0EJYGHR+oCGcc4FRisyOCW1a5auO686grjgEDHNaaUBV
	cHZg34rM2CD2gyzXMSejoNt8FV1i/OXKHi/5Uu+mmizHlDlecxgidI7K7pW7AndL
	l7MomK9mm+NGgfD9Vw9qEKI3pshihcQeY2tXri6IARVA69QQOAxX8HPvBki1yvLL
	c2y54FG1PL0emU6IyCps7mfuq97dS/la2zAWDIkj4uQgi6XMd9IPBfRIVOWV2Z3h
	Pqkr7wopPR/JC5RUEDxm9EomJdWwXi41PF8QeZhgGrbXxTDjWfTJj4XGbMd0FXrL
	g4oSb9QI6VTmLSv1YTW9sz3UspTktWoOJpg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fk4gx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 13:45:55 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94961511b61so762963485a.3
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 05:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796737554; x=1797342354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EHGi1jqYcp86K1TkHH+57OMRbzgsQRiWUOOz7U6gCqs=;
        b=K9AO0SBMWeDhqz99YWmN7tEI1xNjDH73RJfBAg6PpssjlJ8In/XJXwX087x14EMOSM
         vtag0fbnCH8gYXeIlKoK7uvOrmDyngVW9BvYGG/QsXEY1N1TVHmufuuyO40CPh+WImlc
         gSekgMqzqZZzyj4EU8JW42a64NaQEfOxvMvQa2egFsrRRWDA2rYr+htsYPWYIna297rk
         T/f04FZb4L8eTcxxjcnai1SpXZs4HzBNwtbU959eaA6ulOCmpZjFWcKTb2SLCFBPBMmb
         AUOJnwF/3hSXM8TSDHo+X7O1oNlRxUhPk5t3ATvIJPqC1xz1BRd6gnhQkgTfx8O9gePx
         KNzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737554; x=1797342354;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EHGi1jqYcp86K1TkHH+57OMRbzgsQRiWUOOz7U6gCqs=;
        b=fLmO7zGlBfyN40yGY0gFDfUQOg0GgRAu/uNMIy1kg8BF44CKW1pmcCWe9NGFoMekiy
         IC25VvtMGS+uafcsxJ79RWwWv9KTRI28JUAgkD6xUogystYDs6ROQIHpNoINQ9G7jHgR
         NCXoqAiuqJWgkZV+VHpsenQ6JypW+qQ6ifx21M4CjmQfoCjAMqeyzpukN0WaClGj9X1h
         +v/Lea7oOh0aJ5P+nYr2/RHpsKdrOX1xGMhKBXGYZck6mQvZUCS6ec10hKcxFtyq57l9
         Jyym+0dLBOsXAGoULKlerdU0jxdylglAqfcbkK5gfsj4Q57RoIi1FBX5huXcrYtc7u/o
         qXsg==
X-Forwarded-Encrypted: i=1; AL+hErH/5BVYOdIfs865N4KTBuARsyaEGhGFsmWhMs2bxWMV0qpSJoyXMVIHT545DAmlF1Rz9svhr0KzUZSYXg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9RQA6mmuCEhHZjpsyztE29tmbe0fopxHvTEhDlCOVoKN/82gEo
	KXdstq2fFkxC/LUDbiznmjM9lM0rhzstA5ftrbSZ4PYe9d53eOkrsWZFabvWsKCboMRaenKSrA8
	bsr1UOdelQkToQnrnKhoWlGiwDDAQd+WZnIykigwXtJRBmMJo1nClmZ8uETCC9Caytw==
X-Gm-Gg: AZFdTZd96NPfyKQ/11Tc/l14/3MtQFFhdiLM/qoD2QleGC0cruXb4P4IehzWZ+xZabu
	+uz4V/xBZ5ayY2n1IbjqBJXzhLMFwBKJbr5jmDkIBJ9HG3aw8+taHEn6EeIYYwvHw1IZr0eBSJf
	+VcFM3SYHnAbEZiY0kHt3IATN+Edf42pb9GZBH+MZBovN/K+lWfBso90Vyj4EkWkQqHSbkbdNwz
	BaLzuzogECLLNvdzByZjexWmAQH5KnWwaK7NljQoCJkng8jVvqQXfN0MTuhxirf2+lEwhJHVtkl
	SRObP+Fpw/Yew9n2MUrHpFqCAeih/XZ3sFGIml4XfiHkITfrY3m+MlqtDe5homPHGkS88N7FzsZ
	7KI499hoZo3oIy0RGGXMKYl7BVjdpYQCIEFl6JO0ITx1rq2HLTvU8CYU489munyKY
X-Received: by 2002:a05:620a:2586:b0:949:7759:7faa with SMTP id af79cd13be357-94a82de1073mr1984215985a.60.1796737553899;
        Tue, 08 Dec 2026 05:45:53 -0800 (PST)
X-Received: by 2002:a05:620a:2586:b0:949:7759:7faa with SMTP id af79cd13be357-94a82de1073mr1984212485a.60.1796737553470;
        Tue, 08 Dec 2026 05:45:53 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bff5cesm75134285e9.14.2026.12.08.05.45.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:45:52 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>,
        Charles Keepax <ckeepax@opensource.cirrus.com>,
        Vinod Koul <vkoul@kernel.org>
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>,
        Jaroslav Kysela <perex@perex.cz>, Liam Girdwood <lgirdwood@gmail.com>,
        Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Sanyog Kale <sanyog.r.kale@intel.com>, Takashi Iwai <tiwai@suse.com>,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v2 0/2] ASoC: SDCA: PDM data-port terminal support
Date: Tue,  8 Dec 2026 13:45:41 +0000
Message-ID: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-GUID: CenG3tH-pcNH6XZ3qbdlKa8p1QqaW9Uj
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b180a13 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=t2ckbnmCz5D0wuAdOzQA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX+aw7VreG2O3N
 fAhgXvMDiaxowPdVADsxlyKxtVQT32XmIS7all82KpNIszLIoFSm+QuEnBHcZbjvKv+ajZj4JKf
 a2sbRooNds9D4VqP+eQVSUFdrmUyiMQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX+orEdRMdedfR
 5FCnqUze1USk5SmqbnVsNnwI+Zp7vX+T+y7Ymm9FebY1+qYEVec1u5KH7Nsg8/OEcgsp7fUQy+s
 CO0Vn0rLL6BFRPFlCJ0Cl2qFxTvl613CQW4PJxeXeq4V4MpQonDmHsz0XMhPOrprgGNbKwlywLS
 LbvFeRAlsyK+G6qyMuCcSOV8OPgJXL5dCU+1CM5wD4wiwSGpM2Z3fzPDG3SsZzVL6rXH1B6WO60
 y4SeJqpUuhMH1RHy5KeAqb8gtBmwn+/5GDSBz2peI7WX2zj3v1Poh6U4ne4C2AaflwChCUc6cB8
 xPfhzZFErp2mrmYxnwU59CrKezFtT/2kfQgautHVwLmtSoWaOa/E5cjfni8BLYzhcnf9c8F49hx
 7lzugEdT8D1VcsJyyDxXmDPg6MV0+9V1tMYmMOkhmDWpNhypNFXqB+oIG2d2bFEfUkfuLa0AX1M
 5gbd2JQqt2/eY5jcmFA==
X-Proofpoint-ORIG-GUID: CenG3tH-pcNH6XZ3qbdlKa8p1QqaW9Uj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080047

Leftovers from the v1 series [1]. Patches 1-3 landed via
sound-fix-7.4-rc1 and patch 5 ("soundwire: stream: skip bps mismatch
check for PDM streams") landed via soundwire-next as afd88e7ad781.
What remains is patch 4 (the sdca_asoc_dai_is_pdm() helper) and
patch 6 (the SDCA class_function tag that uses it); reposting the
pair so the branch can pick them up.

No functional changes vs v1; Charles' Reviewed-by trailers preserved.

[1] https://lore.kernel.org/all/20261020073856.1177749-1-srinivas.kandagatla@oss.qualcomm.com/

Changes in v2:
 - Rebased onto next-20261207; no code changes.

Srinivas Kandagatla (2):
  ASoC: SDCA: add sdca_asoc_dai_is_pdm() helper
  ASoC: SDCA: class_function: mark PDM data-port terminals

 include/sound/sdca_asoc.h            |  2 ++
 sound/soc/sdca/sdca_asoc.c           | 23 +++++++++++++++++++++++
 sound/soc/sdca/sdca_class_function.c |  3 +++
 3 files changed, 28 insertions(+)

-- 
2.53.0

