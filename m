Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666533;
	b=ow2mgJ5+WCrdA+Kyxb2CtKxFHewypAI6ZtBv+2XE0bDcWfxe4YIR1jWZD4WwRQWQ9dtG
	 t2ZAugY4VOWRFrb47elKlaINyoCTK4Zm+rOWM8jm78Ra1LcK5ANxlzakh49LckN2XshAK
	 3/b8QU9KfSoLr4BFIQObTPlkURCcwojNbYqUHYFdVTnEGBMRkw7w6mfbVLuf8TCIYy0rY
	 WsEuEKFVsbXWr7OwLpdLLHrmx7h9tLrk335whHnVGTJaFRLtpsSuiAXNWuJxmaHzdFPWl
	 ofxpNsvYAbnOeoYkD/f6RrCcIQuX6TYSRLnJiglIZGohu6/PVED+aRRIStkCNpZ2eLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2GeeifScFC4ZLim6HztXbObEm/9YJpkUbxlYdumvw3E=;
	b=zjATvvfkok/mZYI+vCoIIl0H9d/XPCiCk+qjetUB+qvx35rMufyv8JZsi9Ix7soYEeTI
	 hPSzGFGFqP+vQ12D3i7tBJE8TM2pBoLbYHjEcdc6rfx65ekrRj68mBVv1wRq/4Z8jXCB1
	 xXmFFlwUF94fYMO3GezMDVVuuH9a/ch5FDWD2AqIGWVRFg74FiwK/Eu2wLmjOifPOFsYB
	 sEHL4ptZtfUwtjeNzSRWn8QYnumZfwb6VhgGJR/Lkf62GS4rVBFdWwoyTUiDC3rZ4FdAG
	 BHfr0BpwFUWqBmePk2cDC97Pk0F/ong85vCvZJSdMiEMvtnGRbIXtgOjo37r0HxKzhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YRcVSbGm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PurewA88;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F04606A33B
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 18:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24F04606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YRcVSbGm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PurewA88
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GWFp8888351
	for <linux-sound@vger.kernel.org>; Mon, 7 Dec 2026 18:02:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=2GeeifScFC4ZLim6HztXbO
	bEm/9YJpkUbxlYdumvw3E=; b=YRcVSbGmSVO9LGjd8T8lGgQZN43OcaCF/wLhr9
	r19E3L+6l7nORWsbondJLRzbvg2x/HzxmfMyYwIyhHz/7Wz8VjQZQNoqbBzqGXJZ
	b70DUMdG3tOtUbfrnt9IdUs07w8ke2TkW7OsTkB4xZYXBNYosx8hY7hwoj2rA0n/
	tsPqfQMLYMKtaW2f45hjrEPl4Ni8sCd1BHV7kvHJ1bwPLdWNON2idH4epiH+kfso
	yYwmOz6yzhJxYEkDqvUhmvTr76skUTYbuHXVVWNDt3H3c0HbagbuwWOGF9H24CTd
	NOJsdqnUXctricxOgGoXOvBxsio4IKbxdbSVx2hl3PodDXdg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8j8wh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 18:02:11 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so5402543a91.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 10:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666530; x=1797271330; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2GeeifScFC4ZLim6HztXbObEm/9YJpkUbxlYdumvw3E=;
        b=PurewA88X+Z6Lz+soeqlXgbDU0ERFyokwYbbhWAON3vF8XJtZF4x7vrDvZYso34h19
         BEiwyH4sOdr1pztRB3qC8P/Y6S1jCIJwmjw/IGvlw2QU23gVVTHbou5mAYdji+/tA0Jw
         YQApyZl6EPks9fNTztgikaZSoakwKztJBbRmR3XxKIcWpkyFl5xGxv4GqAN3mD3ZcJD3
         IBCqB8cyKBTID8Oait8BpuMhdPdr9BQQWKCcU9q3/I9YpvaPTtlLwsd7oc7ZYRLNdB1b
         t1NdKf3O2qXFhAtkwV3V6y91JjevbIdWP8HYVFOgnZHOdUcs7BaTZDl9jmLReQofHlj8
         JMAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666530; x=1797271330;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2GeeifScFC4ZLim6HztXbObEm/9YJpkUbxlYdumvw3E=;
        b=ySKj8xCkfKu7wfLdU1y7KUKb9JQ7rSJkSWUvXDC2LCEqU5FQKquaIEGtB+kS9Yb7wi
         IjRu/PIDDgcxooHTxHJkR0XLckgh3YV1Jli98+axcfdJqxRdQ+N6f0419gLWq22rvoaH
         ARQWyGsq7yACZlhwRy2pritxaK1EUQ8w/SGWlFVSucozJ3uqFdrgTBK+q2DxwJPc9oDg
         zWCcW93+1mVE7gF3GAdrwa3lHRHKHzpDGMOqCtvAGQFOivPLrtLagidooV8+C5MbKB8h
         tYQOAarPKTIlpfCxmiCoa2bhChc/7JcH9pZFlA6sK5NxDj6bXDygx9lvFQqOgAe3mW4U
         YbUw==
X-Forwarded-Encrypted: i=1; AL+hErEXXwsr/dysKeoZ6V5/R4lKZiLsCNlO8wZbTo/JYpPzFSFHtMMfK9yIk4s5up6Wn/sH5fD3aMbgUljdoA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG3/bUdjZk5N+lKGHWX3Ud4y4FwkDJtWtw3l68YMaeLdpA2PGWX
	pkOEs+zwpSheuKmn5wNvAzCRsatG3p3WHI1ZwCUhALiBFo7YFv0S2qFbiewNCCkPwsERZwR0GML
	eF/ZEaOPs0I1TudjvsMjHpqo3tshoKa2HxJvna9zGR+1OYswCSkzPRKTAa+9jJJSdCg==
X-Gm-Gg: AZFdTZePwr1xJMLatx06GKB2Jsu1tLS/cqWUxhJG76MSxaFp/KN+2kgFJ7eCkiBykq1
	rEF1ik9G1TapUU9MgaKHDTbnTakEb2hgfJokpBehMffQ6KIYb6TDCzaRt3piCxSUqflJOrsFCme
	Oap9k7JlS2Jq8OzHf4gPvxAO5SLZlT480flIkN7MsSgddfOaCgC+nw1S3GrbgCgqJ27etPejXF0
	GjDLVNZ4FN8FSJdTZ+dpjlDKEgeVlj+g7DW5SbsgKbQJnciew6Upt5S6hvwmQMGGcNHRydXdxRc
	VPcP6YFOHcUILVBUHEOJ116LJ0/0j9CMBk4x/7tDwOO4uFK7UHpzMcz7M4Kjmorjcyaq+B5vChO
	lkDXKhJPDa2BkevFZyxEZSbq4lQCs+vJOGDfHbEwM0GO7r3N+uQKC9k5YXMDruHoV9YTA0Wi4e2
	zwjrXRG04rLw==
X-Received: by 2002:a17:90b:5403:b0:3b4:10c3:c1b6 with SMTP id 98e67ed59e1d1-3b5e0651871mr11187437a91.25.1796666530417;
        Mon, 07 Dec 2026 10:02:10 -0800 (PST)
X-Received: by 2002:a17:90b:5403:b0:3b4:10c3:c1b6 with SMTP id 98e67ed59e1d1-3b5e0651871mr11187406a91.25.1796666529880;
        Mon, 07 Dec 2026 10:02:09 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:09 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Subject: [PATCH v9 0/9] ASoC: qcom: Add shikra and Hawi LPASS macro support
Date: Mon, 07 Dec 2026 23:31:38 +0530
Message-Id: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAIL0FmsC/63QXUvDMBQG4L8ycr2MfDVpvfJ/iJTTfNioW2rSB
 mX0v5tujHnR3qgQAgdOnvclZ5Rs9Dahh90ZRZt98uFUhma/Q7qH04vF3pQZMcIkpURiMKZNvX+
 L0KZpGEIcsREdAG+cEIKh8nCI1vnPC/r0fJ3T1L1aPS7SstH7NIb4dUnNdNm7BhAqVgLaXOFyC
 HZd44iUykrKH0NKh48J3nU4Hg/lQktUlndso22WRWLaACeMcaX1hqT+Q9rffo7xVUEVQXWOA5C
 6cVpudKl/dPm1dOvCCF0V6iJUtpKGgOE1JRtdmnuXP0jzPH8D+JayNHwCAAA=
X-Change-ID: 20261106-add_shikra_support-d4baa39f4442
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=7718;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=mLIxHYvX3LQPeya/TrB12Bq1ZWrocaPXD4/mBKV0kp8=;
 b=l6XLB8bSEzWNvs3/Bk7FppECTknRGiwovcl5DcTwdr2Q6QIvkxaAxlXVYnq+0MZfoHy7+wT9g
 U3bRtt3qdOuB4S7YLbIqlqzyBtUGUGTDSo3iRzSDb9Ln7srwo/s4440
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX77sV+UkbXJWZ
 USUXcU+0SUiu8YVy8baK9DtTvzbggmwL2lNQb7u4LAmCdRt5DS0iGNA6KEGIVxyNba/tNysecOT
 aAt16u1kvJDhbp44oxbzq9ZNt8zP9AE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfXwYU0wIjPmuST
 WudQXWqY9RtKUvCPMk9P+Ii0jJc4cj8F1008RkYfg+8ZCjOkEdA8AETxm0F3u16xCHEbsvcxMB5
 ZDxESB4jPretpgCS8cDUakQz8ropjNnEONrS2EjACUzV/cD+qdUQNKXxObZz/pJPlrTA5kQAF47
 UFWHdMbwCgcBKB2huvJDLyfnUPXVBrvXwt15bNipM284Un8cKRKnS29MoCQCvyfmz/jCG8T9p4M
 FMMF7orX3Meo/RZh3BULNwqLl0GZN4ct+rYZMO9dSqnobmLocUjD125OXcTcawFsdSt9h5G8oJs
 ZxvwRvqFliw4bi4XGJ4ujzX0qdy7c5TSjpcYydEWjAXeoUjyFYtwO7N2GR+2lOMvkFRITwRCnKF
 UNhMcqa1HoFXKyX8BUt0wnwntXqJ8FU4IF9Y9bZb5s9phRxzrCla5GocaH0eoBkmBqPvuWU0aRz
 0xDF7kGrVZkjNfCKFBg==
X-Proofpoint-GUID: 7jPeAcnGLsJy5-R2yVFzNpnh1-2ScQAR
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16f4a3 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=iox4zFpeAAAA:8 a=vVXzO8Y9Qna1OQ1r6xcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=FO4_E8m0qiDe52t0p3_H:22 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-ORIG-GUID: 7jPeAcnGLsJy5-R2yVFzNpnh1-2ScQAR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070061

This series adds audio support for two Qualcomm SoC platforms — Shikra
and Hawi — by extending the LPASS codec macro drivers for version 4.0,
and by adding SoundWire microphone capture support to the VA macro.

Shikra (LPASS codec v4.0)
--------------------------
The first part of the series targets the Shikra platform, which
integrates LPASS codec version 4.0. This is not backwards-compatible
with previously described compatibles, so new DT bindings and
standalone compatibles are introduced for the RX and VA macros.

Driver changes include version detection enhancements (including a fix
for the missing v2.9 version string in the common helper), FS counter
bypass programming required before the codec is enabled, and a v4.0
specific regmap configuration covering the additional adaptive filter
(ADPT) blocks at 0x0800..0x09a4.

SoundWire microphone support (VA macro)
----------------------------------------
The VA decimators previously only supported DMIC inputs. A new patch
extends them to accept SoundWire microphone (SMIC) sources as well,
updating the ADC_DMIC_SEL mux programming to be resolved at decimator
enable time rather than at mixer write time, ensuring correct operation
regardless of the order in which userspace restores controls. DMIC-
specific HPF programming is skipped when an SMIC source is active.

Hawi (LPASS codec v4.0)
------------------------
The final three patches, add support for the Hawi (and Maili) platform
which is based on the Bolero LPASS codec v4.0.

While v4.0 shares the same RX and VA macro register layout as the
existing v2.5+ path and reuses those helpers, the TX macro is based on
Bolero v4.0 — an extension of the v9.x TX macro that adds a port-select
stage in the SWR microphone input path and an adaptive filter (ADPT)
block. The ADPT block must be disabled before a decimator is enabled;
this is gated on a new has_adpt flag in match data since the register
does not exist on earlier versions.

New DT bindings document the RX, TX and VA macro compatibles for Hawi,
noting the clock differences: the RX macro uses the 'lpr' clock rather
than 'macro', and the VA macro takes an additional 'heartbeatpulse'
clock sourced from the LPASS VA CSR rate generator.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
Changes in v9:
- Fixed the out-of-range enum value in patch 5, reported by Sashiko and Mark.
- Fixed the issues reported by Sashiko in patches 4 and 8.
- Rebased onto the latest codebase.
- Link to v8: https://patch.msgid.link/20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com

Changes in v8:
- Enable the VA macro heartbeat pulse and the RX/VA macro LPR clocks on Hawi.
- Fixed the issues reported on Sashiko.
- Link to v7: https://patch.msgid.link/20261123-add_shikra_support-v7-0-7bf3aa089fc6@oss.qualcomm.com

Changes in v7:
- Fixed the register mask to use the correct value, as reported by Mark.
- Dropped v4.1, as Hawi and Shikra both use v4.0 with the required
  board-specific configurations.
- Handle FS control and ADPT control through board-specific data while
  sharing the same v4.0 version.
- Link to v6: https://patch.msgid.link/20261106-add_shikra_support-v6-0-2cda302237cc@oss.qualcomm.com

Changes in v6:
- Clarify the LPR vote naming and document why Hawi uses a standalone
  compatible instead of the SM8550 fallback.
- Reorder the Maili/Hawi fallback before the SM8550 fallback.
- Link to v5: https://lore.kernel.org/all/20261014-add_shikra_support_v5-v5-0-fb9f0667e613@oss.qualcomm.com/

Changes in v5:
- dt-bindings: rx-macro: drop the redundant clocks "minItems" from the
  shikra conditional, it is already set at the top level suggested by
  Krzysztof.
- va-macro: shikra: do not hardcode the codec version in match data, read it
  back from the hardware and cross check it against the registerlayout
  selected by the compatible, reported by Ajay, Sashiko.
- va-macro: SoundWire mic: do not let a write to the DMIC/SMIC mux that is not
  part of the active path reprogram the shared ADC_DMIC_SEL bit of a running
  capture, reported by Sashiko.
- va-macro: SoundWire mic: clarify that only the HPF zero gate assertion is
  specific to the DMIC path, in both the commit message and the code as
  suggested by Ajay.
- Add device tree bindings for Maili.
- Prevent duplicate registration of TX DECn MUX controls as suggested by
  Mark.
- Add v4.0-specific regmap_config and default register table.
- Link to v4: https://lore.kernel.org/all/20260922-add_shikra_support-v1-0-6c6cb6444caf@oss.qualcomm.com/ 

Changes in v4:
- Added three new patches for Hawi / LPASS codec v4.0 support (DT bindings,
  TX macro Bolero v4.0, RX/VA macro v4.0)
- Fixed all issues reported by Sashiko in v3.
- Link to v3: https://lore.kernel.org/all/20260917-add_shikra_support-v3-0-fc0e79c341aa@oss.qualcomm.com/

Changes in v3:
- Added Shikra-specific clock constraints for RX and VA Macro DT bindings.
- Restricted clock and clock-names properties to align with Shikra hardware requirements.
- Removed dead code from patch 3 of v2, as suggested by Krzysztof.
- Replaced open-coded checks with a flag-based conditional for LPASS
  codec v4.1 specific configurations.
- Reused existing SoundWire microphone widgets, as suggested by Srinivas.
- Switched the regmap cache type to REGCACHE_MAPLE.
- Link to v2: https://patch.msgid.link/20260910-add_shikra_support-v2-0-fdd2129c696c@oss.qualcomm.com

Changes in v2:
- Updated FS CONTROL and ADPT only for version 4.1, as suggested by Krzysztof.
- Addressed Konrad's review comments from v1 by replacing magic numbers and
  lower hex reg values where appropriate.
- Link to v1: https://patch.msgid.link/20260608172023.2965292-1-mohammad.rafi.shaik@oss.qualcomm.com

To: Srinivas Kandagatla <srini@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-sound@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

---
Mohammad Rafi Shaik (5):
      ASoC: dt-bindings: qcom: Add Shikra RX and VA macro codecs
      ASoC: qcom: lpass-macro-common: Add missing v2.9 version string
      ASoC: qcom: lpass-rx-macro: Add shikra compatible
      ASoC: qcom: lpass-va-macro: Add shikra compatible
      ASoC: qcom: lpass-va-macro: Add SoundWire microphone support

Prasad Kumpatla (4):
      ASoC: dt-bindings: qcom: Add Hawi LPASS macro codecs
      ASoC: dt-bindings: qcom: Add Maili LPASS macro codecs
      ASoC: qcom: lpass-tx-macro: Add support for Hawi
      ASoC: qcom: lpass: Add support for Hawi

 .../bindings/sound/qcom,lpass-rx-macro.yaml        |  39 ++
 .../bindings/sound/qcom,lpass-tx-macro.yaml        |  23 +
 .../bindings/sound/qcom,lpass-va-macro.yaml        |  40 ++
 sound/soc/codecs/lpass-macro-common.h              |   8 +
 sound/soc/codecs/lpass-rx-macro.c                  |  29 +
 sound/soc/codecs/lpass-tx-macro.c                  | 591 ++++++++++++++++++++-
 sound/soc/codecs/lpass-va-macro.c                  | 512 +++++++++++++++++-
 7 files changed, 1207 insertions(+), 35 deletions(-)
---
base-commit: 276d8a5a3bc0e41de725e64ed42324ded712cfe3
change-id: 20261106-add_shikra_support-d4baa39f4442

Best regards,
--  
Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

