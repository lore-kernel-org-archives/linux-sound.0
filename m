Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122664;
	b=rtPyx2inC+WZmXA3WDsrpxH9QMZ9N9Ro3UQA2rpx3HO1vuUWzlRvXH857lACjvho+OVi
	 hPPcxfSOohGh+UDJp8GmI7KOGBhnaBXUm9lPYdbsrfp6nbnV2auKGIvm4UgkTON2is7GU
	 N1bDtmVdSsJZKjIwFXvp10q0+0SFpScUD23uJhf81QgH6UdLzh/Uffd6c9yeYNgijWG3V
	 n3SR5yXd0qm3fRh/s4IaOBWXR5ZRhsRgrNXyxi1mMXPywfe3fdPVjBu4ZuuAYWK8HO5Pb
	 Lbg07346DDvmoaJOSzeiE75Pbk1uVNnHbH6VoiTPPKJOQqHalqWB/xWufseNQcJTfPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sccd0PSoSmDQhE5KrGBdo/YcCKgoRDVHqdUSW1HwOZE=;
	b=iucoa7LIW54ol4Vpxylzv7NFfnqTBHiGzfv43eG//jIn9Ngz3zxgFG9OtKuN2r4rq4iB
	 gORhcRvylbTKmdQywYPjR/aH/wL8z5WBY8p0SrWvKIc+A2126qu+RI4BBcwUsDqA3o4ic
	 dDeMeR1XNHWXgujNzdQTXYqJa+/Vi14m0nI9hkKPgdP25gCjc6D3caExzQNi3ORJz3ZHQ
	 nI6mnz4jPMkxWcFQ4jJTCHQa+oYBry9WV8MbNtMxGQQs4T4vLHlRRwOzxyffxGzlSp6/1
	 GffN0D05flR0IpOx4T6nN0QsgK3vGrqEwLdn7EqJBCR+ckshMZECEtVDwLZH3xz/Wqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fI3TdRxY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=El7Jh3Cx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BF2606A327
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 10:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03BF2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fI3TdRxY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=El7Jh3Cx
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQXlV1484008
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 10:57:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sccd0PSoSmDQhE5KrGBdo/YcCKgoRDVHqdUSW1HwOZE=; b=fI3TdRxYh0uDTQsw
	vNwQ0Wz9vcA+FlwWYIazmaKVngRgDTt5B4XFVhMHrqj0ku1SjoKAhYL5M6wBanc4
	OvnDnTk3pxoISfHqEO65UMwJKahDM9c6ElaGyzs8Ta2UwoaR01x0fNKqx2zYX35+
	McoTG0x210H56NvlKKGxhh6PmKk8t7Ay0QajaXSo0CaLHSIwdhtCmkvR8LY1WWw9
	JNw434I01gsHiWL1Qgw/wBM7N3IAoidIQZ00R3ALKqJcyZ8XzQaR1Gqmgh6HrAIM
	GUCWLka3RXCiANmC71VJApLw02QJCVM60rAj35G0Swg5KpoazFnDa/+2VOYdAKZR
	ocfqhw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4sffa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 10:57:42 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f26dd2165so2794481185a.3
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 02:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796122661; x=1796727461; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sccd0PSoSmDQhE5KrGBdo/YcCKgoRDVHqdUSW1HwOZE=;
        b=El7Jh3CxU0aHgVs/9Pd8ZHqHqhe06dDoCyRtQQRZjg/V4U9GbNOUPaumKMRyaIxXXY
         u9WO80vI3mGv7BtF1aRjmqr9epumiiYfSrz+LoqqJlRluuwdW0Ifr6rH8jzQ1kWXolnt
         SNZWYSv+o9iuthKKNxRx2aXVPG9xTC56UDzEc+apR2nGmSHE6fPjDqvMXSemEujLdPlj
         Kt11mqaB6WYLE0ASdyhNHcTgpaZzjTKCWXHlfL7XIjzFjE2grP5fxbHvJMiIl4buoyOw
         SD8IeArtr/8JEDPYi7O/QJvP/is9Jhk57+/pLea+CNIl8FolHbRh/Ha+PJpxMwk2gekT
         992w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122661; x=1796727461;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sccd0PSoSmDQhE5KrGBdo/YcCKgoRDVHqdUSW1HwOZE=;
        b=vp61vpSX05KyoTwpNxlvsg2CncCta/lRdJQ+HiWeKE7c1OEnbZBglocpwnN8tGpZvo
         JXI0rJUFZfQmwK2LNTlPjX0lX6r5quAkmThqtfF97JmiA535qDnFUlk7l+9O+8sWJToz
         27QEQVVP7UN5sL4zgDiBiwNszb828A8xFRFpVYf//MRcqmLfNyVbOhSh73aT6//aZ4py
         goAhMqR1WBKBUr+TRJjqEWfPAxHKMnMSfoNCwl6IZJYW4Ut+AcYWT3j0JyrElVZjGh1M
         CxMZKxIxv0tCV4iooVn1z5XhFe1NUcEfXxmrhKiHDc+6cUNBdp7x18WoYIxdOKjhU0Ww
         EZdQ==
X-Forwarded-Encrypted: i=1; AL+hErEXC4Akl+D6vFi+vERfaX/m3micPw10mCyZcy7OtOjjhyPtXxMx2j1NJ3mwUdw8ZN2BjNxBS8RTR88I1A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/THm1VDArGHhh89Q3z+C/KkudJrZrs0PW5iGHA+kWBBag6pg4f
	uX5UJnIu6ulLI55H07sDENQH2tgkmWIaBqrsQLrGpJ0VnvWMF6NO6HQMdkQakxCWr5RaJ60hiPz
	hbHT5v20NrhMwfOGazSBAnixxYhU9sSNxD/g1JrXcM0SMLxh5tdOcjpwiY7KP3k8wBQ==
X-Gm-Gg: AZFdTZfO2mXQsv4KanLx8nQLRKwoiqBj73YcgOB3xVSuaWeWcVUFawhh3KT04+Aj7tP
	GXo8oU0ySuVjkCjHREeB8ui4hkJAQzunYUSBvYyQZGhPyXzCpcAcDHU/duUpN57t9Hg2/JwK9qq
	fBUMeSxFfv4oRXxABe2ScCX+nASUgVm0ySh0IAuXk8kWFuZQqDUYqIb27IajFkfVWInLqX/W3jt
	4d+Y671qXIPif72BXh+eJrnLC3LYUZZocDcn3xaiM5SNvXnIXwASmTbNPrTWEt45ubJdgl7suVD
	BpaU+NwJ/jTmJl3x5/x0nwQzB7KRcPJ9EL1aRzUFPQRH9Gw85NFtwhwYQj0rwd1rd+hrQiC8GFu
	ElSWmmzw9eN3qXxKki5eyYgA2hhu0HUg42G7nxvjWV0PCOegWQl/codkoJOiXJlTcZMObopXHKB
	LD
X-Received: by 2002:a05:620a:2605:b0:949:9f1e:d8b with SMTP id af79cd13be357-949ba99cb12mr6464667585a.16.1796122660721;
        Tue, 01 Dec 2026 02:57:40 -0800 (PST)
X-Received: by 2002:a05:620a:2605:b0:949:9f1e:d8b with SMTP id af79cd13be357-949ba99cb12mr6464663685a.16.1796122660187;
        Tue, 01 Dec 2026 02:57:40 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906817ccsm641732985e9.5.2026.12.01.02.57.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:57:39 -0800 (PST)
Message-ID: <21ebf9ad-67f4-4772-8fa5-d290fae80c2e@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:57:38 +0000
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
Subject: Re: [PATCH 1/2] ASoC: qcom: q6asm: fix 24-bit PCM level via media
 format V4/V5
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Michael McAllister <me@michaelmcallister.org>,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126115738.1765949-2-srinivas.kandagatla@oss.qualcomm.com>
 <20261201105202.143108-1-r.mereu.kernel@arduino.cc>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201105202.143108-1-r.mereu.kernel@arduino.cc>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MyBTYWx0ZWRfX3eoKdWvc92DM
 J6K1foSuvOMBRaBrrxvEoO6Jw5p/JR710leEWKuf3QB6/Tza+07HzKiiS3wvhfQjTbbm3SiZMgo
 M1O+yUcoG+0zeyTGZJBzvribtfThPGYadqnFUIhk+ZodMYoXa1AJpTZ340s5vC7IK853Ex0iYhC
 /6k/FoT+DOHWc8R9QtssjrhWXLerOYxCc0wV00g1GJJJD+Sm5ZApefw382yIwG+4v1AmMdTl1VQ
 rf87r3bmA+XSREMxwtRzHTtaV69C8Kxg6eTS3JYWZjD56TkRBuHibLRS0i+iy5UnB7+m6aaE3Di
 uqr1l+zDXLzDrcUiVQhybvEKkCVwQdQ93OxKpbL+w14t0GNN4kEjpV4y7wulaqx1I+sdTsALNiW
 7V2t1zCu5rlMWUQC0kWTdi57L/JO4tfZwe9dI+FbU3NgGuN/FSSPDa/KXGaYyfnAUigxT8COL4r
 OCNJwNTowwk3GRtirmA==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ea826 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=WZlkAHEc5FJ4Ri7OxsEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MyBTYWx0ZWRfXwi/nhphenO6z
 H93o3ziGF78BJFUA4g16EEWOw5HzTG/2OAtI9fL0AzbsvMyl0DeJMSbDwjkKA/baYOd1doRxm75
 8L5EHBHX0tsdBftPq1ZkY4HPRFf8Eh0=
X-Proofpoint-GUID: CEgWAb70m54cPSptJxja_Kcg1bj1FjXe
X-Proofpoint-ORIG-GUID: CEgWAb70m54cPSptJxja_Kcg1bj1FjXe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010043

On 12/1/26 10:52 AM, Riccardo Mereu wrote:
> Capture moved to V4/V5 too (__q6asm_open_read() and
> q6asm_enc_cfg_blk_pcm_format_support()), so "no longer used" without
> "for playback" would be more accurate.
> 
> After this patch ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V2 and
> struct asm_multi_channel_pcm_enc_cfg_v2 have no users left in q6asm.c.
> 
> Unrelated to this series, but found while testing: since commit
> 55207a5b6959 ("soundwire: qcom: add multi-master support") every boot
> on this board hits the WARN_ON_ONCE() in qcom_swrm_port_target(), on the
> first prepare of the codec DMA path. qcom_swrm_compute_params() leaves

This got fixed in
https://lore.kernel.org/all/20261125103825.936939-1-srinivas.kandagatla@oss.qualcomm.com/

--srini
> port_params zeroed for ports whose qcom,ports-word-length is 0xff
> (agatti.dtsi has several), and qcom_swrm_port_params() then writes
> 0xffffffff to DPn_BLOCK_CTRL_1(offset, 0). The write itself is old, the
> WARN only made it visible. I've sent a small fix that skips those
> ports: "soundwire: qcom: skip DPn_BLOCK_CTRL_1 for ports without a word
> length".
> 
> https://lore.kernel.org/r/20261201104714.142340-1-r.mereu.kernel@arduino.cc

