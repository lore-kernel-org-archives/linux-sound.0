Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642632;
	b=l1v92DQlqscgo3WHNBUpuTDWy8tepnMwVyb3/i9E89gcYOO8yudunSgF1PThsAje1LOj
	 K3R3Ub9ImZXZOoVhkqJ1x0jvnBM17L4KD4h6b4GwhZ5kfZ8ZQJFxgEiAG5kWJQPpsCYAn
	 h7+d6k2eK4Cha+7En/ei364eCPk0TYk878hYo408AXChKoTcNkijsMIopXUn5jFKn6for
	 bVJOURoXSwNEgjE9G0Q9NzkPrIq1L3W9ywvrOX7m4evN/iIJkk5dPoJZMChwbY5NQsMLH
	 C8d1jd/0p7TVliRRUSnyMmPb5vp0FHS3kU/qVw1h9gSQoY8WjszpF9XMjKTQjeU09GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642632;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O8/vQtfHFK627nGiO10lwlAFFkdMVKFWQ9TCroTCCjI=;
	b=vZ5op26oUdVHQwJRwC0Hk50iBeRpr6KG9V4SimUVW+v+DRibUaTODQuXsBLummjYzkYI
	 XqyvKn9FlqnYP1l9h4VNeMJ8rxWPVRviN/iq6DPdwPkv3KR23tuxpe1aHsRi0BRDrIg1R
	 wOK5hBM685mRqmE+uVI58Qu501UPyaX4ZCEJGTwi4MgBWscvKQKW31PJBCdpmRksNTl2u
	 CeuBq9uHz02Yju7Isyczypb5+uheSCJ5GuPOHZoIWSsho44eSTvZAGmmWidkiZe3A3kEE
	 RMKdln9LKBaym6mB9YT6Nw61XDWgdXyk7CE/enhVvpG+sOvTccpVn2Fc+bESL+tYceA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdnpZlP8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BJWs/bi1";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42819606A31F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42819606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdnpZlP8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BJWs/bi1
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APpS1068998
	for <linux-sound@vger.kernel.org>; Mon, 7 Dec 2026 11:23:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O8/vQtfHFK627nGiO10lwlAFFkdMVKFWQ9TCroTCCjI=; b=LdnpZlP8Km/5kHtl
	wRjxlV6oAgs5Tq4O+vdKMMjwRUr/GFR98JI4XBG/QulBrOJdW1fe7mm4J5YHgo3K
	/F0673yD+lCLuVvy0t7SkQhOs59IHll68oaohNMt/R9AT9GsFhSdsID4DQIIMOIx
	3H21ymD8aAIpzC/HH546CHcAV/r1PqjYmOY6SrdMv9cgn2jXwWiMtpAPCezN6dKd
	liFNYuXn+nfWKyih3hf7n/Dz8mk1v8zyMqh2gM0xHB6zf4U4uUkWPju779/Y52AL
	Sh0az2Mcz4tKU83ijWG/H5+e28j0rPENwC2AfbRaIdQsr78VGyRIHIMUSyKSNfLG
	3muYEQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8ghkh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 11:23:51 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03a137f6aso31579775ad.3
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796642631; x=1797247431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8/vQtfHFK627nGiO10lwlAFFkdMVKFWQ9TCroTCCjI=;
        b=BJWs/bi1cqJsCsDY1726OFJycILdSL5YEMRrfQ5ZBHLKGzucQH0GuRUM4Db67Rw1rU
         oIc0OEVUfUa5BYkKub+ON3/xKr9gDjhGXIXXbuURx0kwftIqezx92AgumXy91m+I47mr
         NbaDG1glElzcgBvuXhyo1WKVquHDL5jgzmP/X0Uon1GiwoYvx7JFQs77PWRHVcWX6TbH
         WImSc3p+6+fe7QXKWkXgzKgALkjEeGr7pYGZqNL9oAXybrkT0z6YgcekVf0uVWztJEu1
         TcDLclnO+j4DE1I7AZCf6jxF1qzSzy4X9Wc5IftkUDoA2z2/a95tGiD61PaJqdufqIPQ
         /nbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796642631; x=1797247431;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8/vQtfHFK627nGiO10lwlAFFkdMVKFWQ9TCroTCCjI=;
        b=U5L4IRgv58pfyzL7xwqRHGOZ0STNblfXWT420t3rdUeLwaS/8r9R3zzQNoa59eDB0I
         GBPwt+WqNSPR93osyomfdY9qz5Bs0VpE+dWlrT1TCweYbdQ81hUF7PvFJVNY0CrTYdpg
         uuvh0m4ba7yJMYhcviGCG2BjNRKA7fyIed0L6AAjulGeXkf/H3NSIqA1r2aBWYrWkbbz
         2tLj3eOpOLnNt5W9kintaRf3bbLS/bhVGSnteKMBbExMrbd1f+DUpajhTnQfEq/Zaq69
         GqD6Te3s3ditRKJcOuGlMmLz1GT3me8/CZV7APCFcAnCc84Yj+fz/LPMeedqk7I7Cxwr
         aq1g==
X-Forwarded-Encrypted: i=1; AL+hErFOX2fKHw3bjSoAReHs5u+5LAo/LzhCp8yVmJLTwMuEs0xrJ05FQ6y6gV/DtQTNb2hwHlGCA4CD6eDCxA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvaAeh1ZBbcpZpx42JXyEcic1/YQd3sQy39rYHiPYSfzOfV+xS
	+CDZ+cfJ//2gB4pAdiKodsyT9x9nsdPBFmba/TYpgx47akOlbxCMD2Pic4Nz9L2CAQCJsAC/2HX
	2mt2mlFQBufClD1dC3hg2OCSRv8KREI3Jdx4W2CjJnq95sA2nuQLMkjxUpcwATg4Jaw==
X-Gm-Gg: AZFdTZd+U3cfUxoRxhCvvs3peaOXZoDS/GjuIG38qrmu+lQg3m+2MUUNPdU/ZcaM+hD
	5bUp95YCY62f8W0qRfKnie+nTKkdlXpcdAdyOEYwfv2nDuXlOymVN1mdtxHGqpqgnwRJ956SIwk
	uBbRycsYj90MswsB+P04hR5Rgu7D3w5cCKfx6vd/iZ9DXvpvrBM158JEQKZia82PJfT78MEtm01
	qlzrPwQafB2GdlGUcOY02d3QSzzOdVvTLZVIpEqvxkaOSA57HCtF/ZUMqgyqb+KA43b99LrxPN5
	PCbux4dLQPGsWJuGONMeXQuOkr1RBYRCSfC15cg7UJqXhUsY/3rocccl5j91oKJ8jJTw0LctOzR
	h72M4W4zzxyyJxAi3vGBKae0EWT1EhJfv9DkfEaAjbaitw2+bRjttyvrHqx0X7Hg46tqH8OBQCz
	gcQsagoMX9eQ==
X-Received: by 2002:a17:903:8cc:b0:2f0:e841:2e62 with SMTP id d9443c01a7336-2f1ba219ce2mr107714125ad.56.1796642630758;
        Mon, 07 Dec 2026 03:23:50 -0800 (PST)
X-Received: by 2002:a17:903:8cc:b0:2f0:e841:2e62 with SMTP id d9443c01a7336-2f1ba219ce2mr107713865ad.56.1796642630262;
        Mon, 07 Dec 2026 03:23:50 -0800 (PST)
Received: from [10.218.21.154] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa381sm48351645ad.14.2026.12.07.03.23.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:23:49 -0800 (PST)
Message-ID: <388c086f-4d92-4300-95ef-a2db4b65f284@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:53:43 +0530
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
Subject: Re: [PATCH v8 5/9] ASoC: qcom: lpass-va-macro: Add SoundWire
 microphone support
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
 <20261201-add_shikra_support-v8-5-5e56d0ad3810@oss.qualcomm.com>
 <179640753686.164407.6765071033595737899.b4-review@b4>
Content-Language: en-US
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
In-Reply-To: <179640753686.164407.6765071033595737899.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX2rLU1ngD6jc7
 WvBi5pdadefquqO/VhQQClJKdAHjHGvznalYNXUxks+oghTtAJxXdF8xcBsSQy73am8COr9gvbB
 JFm5OYWU7fEREAjHZt7SVqpeBZw8hfk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfXzt3rtRlcJWOV
 mKsKp3rnL/ajmW0dz7r4D9hyqKu7Vzh8VZNKOyHA0NDIUHNGCHbG8AqUOo6oGvuyTstlICljR64
 In0wA8Rx7hJVTZBeFvDYCpN/azfAtjd77Kz0c8cM4nghobexBk8MalYrmLFYmdahwbTAn23qOXc
 uilDj7gS42SZiBGTg5U84aypUPt0fGpvOhzJ62n3imV/9YzTNW4H84L0MVqZY4ux0uZHQQtY8O5
 zkKGSkK9D1YJP6deE4LZrmFsD5MjNS1rgQYCAAAO9ZjlWX2p4M7YwNBUZ4C4Vh7axreEFf7h3Dx
 VEPfsK169W0OUxpHl/9Z7GSvFbVRxUZC9zI7i+beMMckNKjVD/EY+1aRbDn20oPqu6U4/B+0UJ/
 xteaYYYbuKqdD0I9N2RjNYzI2aK+wVjkWQG/EfY14AdARWbU8N1bCq9nzOUybZJUUPh8BjUwmO9
 tRu7sn0mrxsymqhvFFg==
X-Proofpoint-GUID: x4pWwTf_T9UiQl96pufmQ8EC7s9NWBPj
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b169747 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=DXxPkaFuUzSoxxUtQIkA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: x4pWwTf_T9UiQl96pufmQ8EC7s9NWBPj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070035



On 12/4/2026 11:35 PM, Mark Brown wrote:
>> The VA decimators can currently capture audio only from DMIC inputs.
>> Add support for routing audio from SoundWire microphone (SMIC) inputs
>> as well.
> 
>> +static int va_macro_put_dec_mux(struct snd_kcontrol *kcontrol,
>> +				struct snd_ctl_elem_value *ucontrol)
>> +{
>> +	struct snd_soc_dapm_widget *widget = snd_soc_dapm_kcontrol_to_widget(kcontrol);
>> +	struct snd_soc_component *component =
>> +		snd_soc_dapm_to_component(widget->dapm);
>> +	struct soc_enum *e = (struct soc_enum *)kcontrol->private_value;
>> +	unsigned int val;
>> +	u16 mic_sel_reg;
>> +
>> +	val = ucontrol->value.enumerated.item[0];
> 
> ...
> 
>> +	/*
>> +	 * This mux selects the input domain of the decimator, so ADC_DMIC_SEL
>> +	 * has to follow it. When both sub muxes have an input selected the
>> +	 * decimator stays powered across the switch, so va_macro_enable_dec()
>> +	 * does not run and would leave ADC_DMIC_SEL on the previous domain.
>> +	 */
>> +	snd_soc_component_update_bits(component, mic_sel_reg,
>> +				      CDC_VA_TX_PATH_ADC_DMIC_SEL_MASK,
>> +				      val ? CDC_VA_TX_PATH_ADC_DMIC_SEL_ADC :
>> +					    CDC_VA_TX_PATH_ADC_DMIC_SEL_DMIC);
> 
> The value ends up being constrained by this ternery but we should really
> validate the enum passed in from userspace.  Should we also have some
> sync with DAPM here - I think these get read during power up?


Agreed on both, will fix in v9.

will add the "if (val >= e->items) return -EINVAL;" check that
tx_macro_put_dec_enum() does, and yes, these are read during power up 
va_macro_enable_dec() resolves ADC_DMIC_SEL at PRE_PMU from 
is_amic_enabled().

So in v9 the put callback calls snd_soc_dapm_put_enum_double() first and 
only programs ADC_DMIC_SELonce it succeeds, using the same 
is_amic_enabled() read instead of the raw ucontrol value.

Thanks,
Rafi

> 

