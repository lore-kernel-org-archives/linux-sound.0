Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827479;
	b=rHZyxhIVyDRhQDG7WKH5I9ihwlsWpgJnc3E5efqOJYV9j3w4LEEcDoEcgfdE+Jb1m15R
	 9cSUOQh2/swnasLQ9lH5TVSoJjRWOJPYaX/fbig6mOGM3xyaBY0SI+UgtFAXEoSkWq93C
	 +KeSgA4In8lH3rZVsfGehawif+vlj9G2D6S1wsNPAgGLe7mo35kmxSYQZOSrzPbPSL8Yj
	 Tyy6SJKUUYOiMb6tE82Y7gAumTYKp1CHmYpVYj4EzJCop0fpjjAuDArsCmGTpPcyTHq9H
	 y27LTuJAqX4QBxRY3AaOYB+V0UQzEQEvQS9Yx/O8dXOl2fvUdimoI6MpO7ksTuGF6qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UkXAI1Yw6dquPnubPXE6DXDZv7mB30hBnqgS7bAcBA8=;
	b=0Cjp1QTZVNaddkOm4+z45H1UkbaYHaE0RC0ebK621I0ly9M2foWdt3wg1sWbLLIzMBd/
	 KAIjCwA3FrAz/Ai2uM3rlThAbPCoOVxsefsX9LPFfwY9PU8LkUrBorj7qdkXKG4RaFNbW
	 t8oRLqlcnLlqobNQyYRoEXOQwVb2UkqqYKQRUTsDjaC1j0bevCwQk5vHV7V3VOYatXgN3
	 IJog0M7F6InToemC+fH3i6T+qP9LxSyPKO8OeZd+OCUNIEQ/l2nHmeZfMhpnGAW+EtO+A
	 uNczBEyJAwNyr8980IBumoLbo5h0Mu0L/N3NmLx/asgVOPz9Rfj6FI5QC6daGDt5PSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvSiZ6G6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W4ZpjmP0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFB2606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 14:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvSiZ6G6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W4ZpjmP0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASjaj3088186
	for <linux-sound@vger.kernel.org>; Wed, 9 Dec 2026 14:44:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UkXAI1Yw6dquPnubPXE6DXDZv7mB30hBnqgS7bAcBA8=; b=BvSiZ6G6ATYVFqNn
	ZojoEeG1lTumEKoJH58klCcAv8HR3qYayzMQMzvPKrntfjbEw4V4s7gCJTbJXOM4
	szVvtPztO/Ka3/vmdjR+CD5XCnZsokTWaNxghjI4g+wffJMJ3vrxa+5Qvy3Iiy2e
	a3OR/y5Ug3rGcfEISEKdWfArLfTlWa2SMsmKvNBqyR+JgLoCDYkmWd6yi6AxfhQV
	hzbkIYPnboyPlmmXkg/Bk2++kELKTdXSK8U8s78WQOtJeT55nEJDwAx9Abea+svr
	C8xP9XwkAtPzSf1u0tRCwS/NwjANfE3cIK+D+JJLon8Eosa7rcugdhBgOzUQuGrx
	3IFdJw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t315-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 14:44:37 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9460411fce4so15213285a.2
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 06:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827477; x=1797432277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UkXAI1Yw6dquPnubPXE6DXDZv7mB30hBnqgS7bAcBA8=;
        b=W4ZpjmP0L1/Wj+4o18QoaVlIZCxGbfxkNiGsbSuL+CR8Bze3qmm74dDlgLQDEPIoc5
         2SBNWlTh4f4ekZN7xR7bNpOl7EkooWgd3ZLsLJ9nXYfmxGmM/loEzulQHSLIqZQI2ZiB
         FFJUPpNcCOazhrg1jU1iVae7EC5faqMyVqjSpFQDeM8rVLc2vflkQ/w5Wzd13e3mR7sM
         2qQjNjNY2UudY8YUzvQbrK2DFfaP3bfMKX9y9Xjqfewx4tE6eoKLjOMCmZkBDfF7nPuR
         7JX/Hl8HWDDrr8ard9KX5rWL/EMbZQynRjw+gGK5sJMaLVBd7S+PLD1HsAy2cGeLq4wN
         zwqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827477; x=1797432277;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UkXAI1Yw6dquPnubPXE6DXDZv7mB30hBnqgS7bAcBA8=;
        b=EEusN5wCQR9oqf7Tpa3guiKZTFaySd4fWUop6xkC5r/8fOWdM5Jm7MI2dTe0lpLCWU
         fE2uPIc93jAznRQbxiv61HebGwaoFnjlWJOSmrkS9obOrpVjeDINQz/DkF8aMZNna91n
         I64rXq8OnxJtiI9r3RN4cBdtzpB0ADAP0ud66QbacVSTX4j77njU/KcpBywxQeIWri4n
         MNjZ5XFBYySTeEw8DPxml49RSbSKIEY4sCTXk0euGX2QoWkkY6ms01G4//GC0JhRNnma
         D0yL+ZY8+d4lr56j3BcwLDj5NAoYzrihdTrzcr9+TJVZqtAhSPqefWx+9ukaQVqQ+I5m
         Jz5w==
X-Forwarded-Encrypted: i=1; AL+hErG1UiFpNWg9YJfvOFBsWuJ1DJCbaIMGA9/GHlLIlCv4HWid4ocBlyrdC0gxjfPO7H3g+gAmohhI6IBMOw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9e5WmLViTM+eM9cZGHRjmiVgPOgKtH0Bb38fphozq/DL9yGgYr
	rgj5/GGQo3bcP5bEfE6FnRXAWTmjrMtIubbbbXif8HQEhG5TVgtnkTE2zVu49Dw1s+L23snwENb
	+Ci5dD3JyQ5GSz6wB3tRdTu6RfjYHDSF8AxQKXBs3qrF8Hb9slHwpU/hg3xLOa/PwTQ==
X-Gm-Gg: AZFdTZfrbVhdVpYK966VZ/pSl/bcw/2M7iU3mjB9SDUACiyitToHaOjXgGIWfxeAPph
	mHH+lYX4m6aQxOho3oxlSu2W1SBiFYVHwgz1Wb4jZpyl2iSzqSSsdZ5z/RStzWfCE4prJJeOsY0
	qHo0kb3soLj3tK3FqQfOotof55T/8oFfa2cQ0DjFLDKzCmHWNLgXYL7RnAJlmPAG01ubypaTSl7
	S0eHa6OuvhX+Y+3NZyO2WmD4cnm1BLTD9zsotkDfDYJmX0rm4SNqzxPNzeD7h0BLk6zmjZtqjX+
	RZ97YNiVnxVE80LequlF/NKlbsvoZ9NXe0jL9xygI1k5jnLGCIJ/XJyPXhECOGvVFyY2H6T67eJ
	YV3YayGDaLls6+rDmZDrBSMQy///mPgiJbJelCR20cNv8AElNWxV1/s0YckPGBLdIlYjogw==
X-Received: by 2002:a05:620a:730d:20b0:949:5a32:af48 with SMTP id af79cd13be357-94ac94500bdmr230252485a.3.1796827476933;
        Wed, 09 Dec 2026 06:44:36 -0800 (PST)
X-Received: by 2002:a05:620a:730d:20b0:949:5a32:af48 with SMTP id af79cd13be357-94ac94500bdmr230245885a.3.1796827476143;
        Wed, 09 Dec 2026 06:44:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66643cb3sm773621a12.19.2026.12.09.06.44.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:44:35 -0800 (PST)
Message-ID: <edcbefb2-37a6-44da-82ab-ee36052b13cb@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:44:33 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: sc8180x: add SLIMbus controller
 and BAM DMA nodes
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-sound@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
References: <20261207-sc8180x-audio-dts-v2-0-76fa3de4de5c@gmail.com>
 <20261207-sc8180x-audio-dts-v2-1-76fa3de4de5c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sc8180x-audio-dts-v2-1-76fa3de4de5c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: P8uBr8nYNgnyOAQRcclDZ1pIO90m_wPH
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b196955 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gLx3dIOWAj1M_O_JJTwA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfXyCyHRkd+lDUF
 uf8lK/ureaTdXIPEFiCeinhKstPK62HEE/dw8iFu2N6RueUUB5UeyAOpMZ6kwPqff8dWPous2xg
 LLhcaGlceIj3tbaMs/O1/R8yXDcyfCQ=
X-Proofpoint-ORIG-GUID: P8uBr8nYNgnyOAQRcclDZ1pIO90m_wPH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX0uhY9dJ+mZ47
 vbKn/YSVEz8TgAyR8pBx/M9vWSb6XhqR32MNi1lPoXBBz0/NPQ1A5Wdunhty3Hdvu1BPZp79fZU
 glbV8qy9FtrJvgvysbqzMKra/e1lXNzPwhqttekCfKuXYfs8OhR9nIN4zveID4m2GMpXkJDlCqY
 REH1m2aBHJMaiym2H3KzCEwJXpkdgQSG3H9WAV5Mj5HkPMlHtY9AEFXQuRR1Dh+wbtV+t9DBJi0
 TrY8piVl9wb5ObdUQaXYDPNbgAis8Eq9rsVcqAbuJyqfRcnLCkBQGlhMvsDFIIb5ztooy1oqUIk
 p4HmOxgOWa2VBmJ3fCSP+WJ4HYdnPVO86KQH1BzVBOJz3LEm2goesWvW453pxTzORuDUYa6WpGR
 nr5ATLakuKzzajiAQ1DcnJoM2+9Fui6DyZRZs2AhBIieHYyim1pb4J79YU9UldPKKzY6Rtgeqwg
 07CxkuVihiidaSggwDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090055

On 12/7/26 2:18 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the LPASS SLIMbus NGD v2.1.0 controller (slim at 0x171c0000) and its
> companion remotely controlled BAM DMA controller (slimbam at 0x17184000)
> to sc8180x.dtsi, disabled by default for board-level opt-in.
> 
> The 23 BAM channels (0x2a000 MMIO window) and 4 execution environments
> match the SC8180X ADSP bam_sec_config pipe allocation (0x0003ffe7 for
> ADSP EE0 and 0x007c0018 for APSS EE1) and are required in DT because the
> LPASS BAM clock is managed remotely by the ADSP.
> 
> On SC8180X boards such as the Microsoft Surface Pro X, SLIMbus connects
> the WCD934x audio codec (and downstream SoundWire WSA881x speaker
> amplifiers) to the ADSP.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
