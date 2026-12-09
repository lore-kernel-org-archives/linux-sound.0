Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827553;
	b=rnez4UCR+Oaq6DRRNDoLPVhoy0tuvKuIJ7KOc0aG7KedtRC68gLplBukqvlghQXrb1ju
	 LYjIv+cgwUfn+aNzPBrzE/xQ6oC/vq5ZYvR/VNnkswWXB0dHHRoegdYIaddmZ7m7eadFX
	 CdjPMji4Qyuyg8eUdHEMgIcxLzaqCcAMGhSVika09OIOZvcksXANt3V4lWunLFAKQmE0h
	 YWmMZE/P/YY13FoPEYsSvZhP165XxV3iD//ruevlxLBswulsZYrYshbA2HqYc6magbbpu
	 Iy3PbNqQ3AhBcJ50ul9Hyv0PnnuyT+fEEnqjI0eF9ljHvUbsA8Wuj/roY3aKJ7+0K+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n0oS0eGv/FI6BPFZIWzobJMj/cs78UfiudP+Ib2YAq4=;
	b=Q3OWI1bQLPPYHJ6YgHGOEtjqOAm9iVkOoNyW/VumkMzrmWqiUQvcljfgefTtnMnp5giU
	 MVpLYiceyV5OUHiu0XBZYut774AmdCduBacab/lKvHMQOp07cygBMLsqbgadFx/AVflvP
	 nzgwoRY34/rkdM64wCWcFGW1q/7dMx8E/pEQdVCtCVEkVIV6nmvuXaYXXDREqb8pvNJeu
	 IuyAVBfLBLcjctZx1EXlkZGIKouKLYaTGvkDkMBCmvtofrybHz5wc6QBCnrH44NTgX7LO
	 2ULRdhiHJTDauV5/tj6ZltqVyt39jh5bfoMxKyUtRpIIfO6edimrIN+HrI/UxK2ycOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cFquppAW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F9S7Vcfl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0D5606A32D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 14:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD0D5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cFquppAW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F9S7Vcfl
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMTe7045692
	for <linux-sound@vger.kernel.org>; Wed, 9 Dec 2026 14:45:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n0oS0eGv/FI6BPFZIWzobJMj/cs78UfiudP+Ib2YAq4=; b=cFquppAWZlIKThbz
	C2rGiOOJ90YnCyJkBH1V5d8t+YdyV6lubrz9w0S7UQd1z40SFumu3rDfWBSD97HY
	nYIpnZN2XVtY52aSkb5hkMET5lqdNFvlkl+xeqt4X1cyz2O/yFA2L700093Gt8cy
	Ln560Q7X2sTLk9iGzCPAGIdNNMiTdh/Bta/Iqtvo9rKy/fm5cdtELtZbwOBZp6vl
	6cGFuN9tlttbOIGW4uKQvc3cYgpRRP17jfB18HucsLn7OKBDufbaM3vDq5eppXa2
	lFXpsUSFOgNYYR5jwqydMnIG3hjZ//9L8tdRltYV/lzvg52g1llJIdEbGKd8Vaf9
	L/06CA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqg3s9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 14:45:51 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e0a790645so11787241.2
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 06:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827551; x=1797432351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n0oS0eGv/FI6BPFZIWzobJMj/cs78UfiudP+Ib2YAq4=;
        b=F9S7VcflL8hW4uhCkqqb1DoBWICoiEaa7JD8D5oRD2VO380e81qhWRpNYl9Crv8hJy
         WGF29zHqCTnY83G9KCaz7jj9QKIzAOqET/nsoLtzS3O3muLy2MPvS2553PlFUfdBZukP
         hWSWa07e7liCT9yPQld55eSlT2RnoWM6RWb51/aEMPOYU+HIrH92hVCw0AqRg1L0rDPu
         n0N+bX9urV8YqKD2gQO3NOIBdU8cec/JSN6nLmwA/8OyGIo3QEpbcKcwcal5dLLD6ou4
         QSoSTA6qJnWvWcHmAn4VQ0XqW1z5JkiOCmKNFsf70Bejncc11JfbmVLHL1eNFNmgImA2
         psUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827551; x=1797432351;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n0oS0eGv/FI6BPFZIWzobJMj/cs78UfiudP+Ib2YAq4=;
        b=Ub2f8jCzA8xQtwm5wiGb4qMFl+LyubjlfBwk218bsp/fsyU0L/B6uBNT/QmdJGBUC5
         YPb39lmsLI0yzAZZ4DGt3Nf+6EM5KlD23lyc0ofIvt6bkDRCwT3OZy2vphROOTDSO29N
         Zp3YjfUn6ulpitryIhxS9puOSg1KdGIjp+8lUwzfFY21xp07TlepIZEcPwR9uhJVWiSy
         PNLBxHRn4I4oFUPf2k1T5msCqf/ynkh6ozAr5OfpctgfOp2RRRWMhkZM8DLfrvkI+qro
         wob07uYHWD3fW2ByWywx/FMy+SRHHR6SncY/cUfHu6+/f/trktWs9uSsh/++4nGxPdqf
         Pzcw==
X-Forwarded-Encrypted: i=1; AL+hErHPxcafMWydguM1T8WrYcyZk0lKyLNHvSGWkEhoXybcTAGOEtknsC3y4PJRBDn54CL0ZeQhu3zl1xePxg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGdUN090gqcXZn6drqY8N/TXLVDQNyia5zsDvPIR8qTnDlmrhLv
	VQgh0uDzdzNRQ8/H5lB6ww+ecassZ28Z5CUlDqoCj3JUFIvmHH5nVWHuykdpLcfCz89r35jCqvV
	GYemLntIuWEObDoJED3l1f1QI81yQ6TrTLmndd5pUh/q28NR0CJI+Er6oK7A+BZbwIA==
X-Gm-Gg: AZFdTZeE4qLoAIQN5o4a9zBHAzLDYKP7tpG1hOCIbR8umX4t0O6T4Tp4GGjDpayPMJM
	JyCzYV3DKEg2ppFRzbBjJHlyBXKafS3KUj92344J5ABhT5RmfvB2dkxhjgOT0J0Oz805+v50cX6
	4cPpGO1O70NPLTphzG0d8kElyiEiDerpJIlLnWXjEelTWezLeR2rI+fu9tCz/ksgln29caO8bvB
	vC5exfJK8U4zCgJA8JZmXmsrr2Gu3diXyhvn19D6gnjqBH5w7CMbmCvy1K/joKyNI8y9Rjj807F
	WCAruI6Wwsil5tSXsoudJ2p7J0cRI/Mh2sQKQ5C0SL0cPHvVdK8egxxnzCdF1wdEui2TF+sf6HX
	bn389xJrnDY7RjPTkrUcXJOeQ1HJyHT5+6j/mrftyaHfNjr1908wVha2Eqa+DXxBuTNR2ww==
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr679962e0c.2.1796827550877;
        Wed, 09 Dec 2026 06:45:50 -0800 (PST)
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr679909e0c.2.1796827550268;
        Wed, 09 Dec 2026 06:45:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c47a2bsm85992466b.56.2026.12.09.06.45.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:45:49 -0800 (PST)
Message-ID: <138400cf-54f4-42f7-a661-9c16fc888007@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:45:47 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add ADSP APR audio
 services
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-sound@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
References: <20261207-sc8180x-audio-dts-v2-0-76fa3de4de5c@gmail.com>
 <20261207-sc8180x-audio-dts-v2-2-76fa3de4de5c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sc8180x-audio-dts-v2-2-76fa3de4de5c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b19699f cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=FfVB4uYWELPgMJDw9qgA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: 1n42dY6twjLzke4x2f3bbKhKKMN5QeIj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX8M8EjXdu+z51
 hQoqa4TPxWc5tBeBI1OqtnaVAgK75cEPxNG3Az83Q8PJgwBVEdS2vNWWc6qs+7BYttBrVQWKFD7
 Vf9QlDMB1h5Dl2N1iH1wBnqZXFo4S0s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX2AfUGecLc38P
 J3oVct/A4KpwaJIIVH5susfSPeLSBjR2s9AebTuWh0hc0tLlyDlb7Xs/GWhmQsJrEC/1Aq+zyEY
 Bn5nweLMDbg69vDJuyNetvtAOW2NwPee6svDacfDb+0MalpEMEn4mPvJ6X67PjgkMV4zRi+xkKb
 mHOZtCJMe00BWOhFf1E4F8sPiNvtFJIM99ssuP5DPoP/gkyh7vp/whTBN6lsVdusb6QE8OI6nvY
 kD35PhvN7Lszte0Xq9al7Q116BPdj27vKEYvT32fOvarZPFyQOiHhGVMxvnAgudsSSzXlsoTTi8
 9hohueVa7AxJC3Z+PRRcp6PLmtP25GGSuIouJdAi7xvWw0Wt/NmgKyNNecbYcw8olvSIFXweHT6
 79yyMOlp64kPNpyF2WezeZ0q/KAdVJSNoYGLv9IpbNorNz0NXIQbGaCZwWvAkc9EXE9m3+IGV57
 E1uIh3JcCgPhdMLD3wg==
X-Proofpoint-ORIG-GUID: 1n42dY6twjLzke4x2f3bbKhKKMN5QeIj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090055

On 12/7/26 2:18 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Populate the APR v2 node and its static Q6DSP audio services (q6core,
> q6afe, q6asm, and q6adm) under the ADSP GLINK edge in sc8180x.dtsi.
> 
> The protection-domain path ("avs/audio", "msm/adsp/audio_pd") and Q6ASM
> SMMU stream ID (0x1b21) match the SC8180X ADSP firmware (adspua.jsn) and
> have been verified with WCD934x/WSA881x audio playback and capture on a
> Microsoft Surface Pro X SQ2.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
