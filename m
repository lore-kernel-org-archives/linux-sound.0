Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118123;
	b=fL9F6HubpF57fufo7cT4996jhc6gsFqnuKtNtFNf3lPRIrrOP8jJFOoeFwc8aMqpCy9b
	 m7INYyUFVk5UHDozNGXJAawRtcXwznVoDURxBiZpsqvQWRPXM9rm7Uq2Rft5WG6xsiQf0
	 wEzkzSXYDXjQsL+DElcKRiVxPT02CB/OsSV+StzP1iOfnaVYfSyQ+0CQ+kq8tV2iCqjOM
	 0qleExifuuFRLYLbA2IjJJ2ejgoPREL3DOQGHeRzbz24CCk6mOgPrepRKuRnM0hkzz0/X
	 s6Frz1BeW2RJhQho0FOEf+imAm6w2+7CrQmdlI0s5oMVbK9xTc5dQAP09wKBARKzSLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MhHf/lBA+NDGzHNYzCy3pfwoX7cJ/GZVZc5v/EfhAYQ=;
	b=NuPagZriCbTBwI1vyVNBqIhSQQxYnmQgPBdNHij/T7gdf0XUhYGZ5pX1Q4uwgxannded
	 a8z9sPKdbCdDSkCBIgOtcLgzSd27wTQYIeGB/cB4uGrChB5lpo+CRWXFXOmJLAV0PcAdC
	 q2rR236F7g1n9mNXOSpROH2nN/BODNCsbI/ajHOr43kriZDvpqTfMdE9TUwYByzLrlAxW
	 1afxkJxqqsmlExNbWOyFg2aZz7hjiozzUALVOGLHnUZX4qMYJqGLon1nwgU8OHbrRdcBu
	 A79ZWru13hGHdWIUXoGkwvm6Iazrj5dLBmjbT00Msf8YWVS/8yt7HI1oPS8d5ySfupg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kFyRtrpy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OjexF/m0";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7605E606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 09:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7605E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kFyRtrpy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OjexF/m0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16mjKK469130
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 09:42:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MhHf/lBA+NDGzHNYzCy3pfwoX7cJ/GZVZc5v/EfhAYQ=; b=kFyRtrpyFDpGSgn5
	GEa4Cx8AFVLgZnmPY+rrR0TbKtJyOsWbpsC8MJtYOokiY6ZZY9thgPegIoy9f1Ew
	qwXvdpS2UtHDy9VSvJIEfWMjKOmJscmyzyVmvabvEnZjr6SDJBw+b/+8L91b6yc+
	pYk6lC8f7dGvn/ZgiL6PUgQ7g5pHPPvOvWpFUA54U2Xcv+7PI4m8O9wkSnnJaDzp
	8pjAgjSnGuHjiR7+ExQGlQcvIjaWsKVh/lf2vSXvLONd60Hyf6ZfMJFkV2Xpri7F
	py82tKeCvkJW+r9bCddae7uBXyFUt7MKcGjK3l74TINCO2ukBTEZYOeDuBEl9jJ3
	ANRFTg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa20qmh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 09:42:01 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d3ad11f50so16128171cf.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 01:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796118121; x=1796722921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MhHf/lBA+NDGzHNYzCy3pfwoX7cJ/GZVZc5v/EfhAYQ=;
        b=OjexF/m0WEnRDQcIqGyalL8YGjUHiUpNrua+QJl3zifYUnT61Bfh1RJU23RYgjJgJE
         6DU8EPPxDFf4qqB/EX/amHnV6RMe3kLbOwqxVjZFpl+9iy9td/6h3A+PKjWO9vpBh/9b
         hdVltaO4EbUw9DmfWYGaVRNlKWQjnXRbEZzE6u6qczyv6pdHpwEfCMw55k+476Apb9m/
         jNQFlwOA3kyfwarRDbCVxAG5hPp0T0U79Wmsbhvn/wiZAtFidxUUt01by1k34zXZI4gR
         tnxG0Ci2S9Lh+K6edtZQGd6asjhCC6i8aFbv/mxtS0D38p8WvczfleBshzX7XukT0F1t
         x7Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118121; x=1796722921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MhHf/lBA+NDGzHNYzCy3pfwoX7cJ/GZVZc5v/EfhAYQ=;
        b=Ja+TIAus+wi10ywElEzGpCpEgjaPHcwyM8/cWbrzOjw7hDG2MbtLTl+w8S71HN+fdZ
         sVt5yRzXI+XLRlsP+saa1Rj1YnfrxNL9B86TOk6K4AmXwiZJXB9Md67+2Gb5RnPkjCBc
         uX0cSLz1wanhKZbTbEC7S9xtl0Bf0/ep1uBD80TjKR/RgDLMkrWscGCq2VwuIoZgy2cc
         HKXw8kq38FCAg0mSx9O9EDpX6OaEwd1UZLHfRQsW5zwDui8rVVIDeDyga5eV3BBIToNP
         4wFBy3qGaOnhrlVCp6kzCVWnwOXgYPxbqnA02VNoBEzcGVbViXTVu3quiEB2hI61g3Og
         1SiQ==
X-Forwarded-Encrypted: i=1; AL+hErG1Ii2wM+1FFi3HFvXHZIRqKMvdwnicNfkcaggcVeKMqNDJ8StJ8+pVRRc5n6TBpffVU2pANFAIels2Fw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+modqU+LrZna4cf0E+NxJer4PnVE/fIcnZAVSiGJeGMjPzMWcb
	5SnOwWJ+NlV8742vTEoIg622d2dtckgNzynmYlEwNJsgGj7LmlsN6sHq6cQjEIS/tbcU9917egn
	/Sd9VBF5GEzyG5reRYioo+TrkILXkgwL94LcT9nmT4rtPVSHBw5JOzVA0evrmxp0Duw==
X-Gm-Gg: AZFdTZcge/8F562WPXL7aPur+s+WPg/SdrRy7KJxAN1aH8vxaMOfzGRaKGzPz8/qRKb
	njtyHhpOodejuGhZqx2Wyv5zE29rJhWpE42lhJuXh5Eo3UHjptqj9X/wVBuR7nzQDPRvSnLJA1D
	wLchzWVbO4PvMo4FwKgdsk0MQprGTBrAvov7M8gwEJBEoPV/tz7rBEcYhlzTQPGU2uQdGRH5ON/
	XtJ77MtcFhAvtDZggJXwhWEzNd8S88UI/tLpmu29Btf5/xQSajYHih/cKg4USPAVR2/fYA9Xg1T
	Uz7x0RKOAcgqLW6sVt+Rkf1xvddyFjZxY/rL6S/88dFsBFS0twosZP73uv2X4+0pBS6rGqUev2T
	KbUWvHoutEd1hJU9/40NMXxXVzyo0q2p6/NV88GFQd0bGNplBnjHpUqRqiGzNJXcIfPl0DQ==
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr5272660185a.3.1796118120722;
        Tue, 01 Dec 2026 01:42:00 -0800 (PST)
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr5272656385a.3.1796118120137;
        Tue, 01 Dec 2026 01:42:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef9244sm614297166b.28.2026.12.01.01.41.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:41:59 -0800 (PST)
Message-ID: <3bb9e3fa-7813-4bd4-8abb-19f66cb93584@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:41:57 +0100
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
Subject: Re: [PATCH v2] soundwire: qcom: wait for the link to stop before
 gating the clock
To: Luke Macken <luke@phorex.org>, srini@kernel.org, vkoul@kernel.org,
        yung-chuan.liao@linux.intel.com
Cc: pierre-louis.bossart@linux.dev, okerixx@gmail.com,
        gopi.kanala@oss.qualcomm.com, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130195511.1713480-1-luke@phorex.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130195511.1713480-1-luke@phorex.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0e9669 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=_dRij9bGa7NbiKAu:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=8nCAa18PhslszeKlf1sA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: RrFoDj7NI3GiqDLNHnDl5uvaI_IE8lth
X-Proofpoint-ORIG-GUID: RrFoDj7NI3GiqDLNHnDl5uvaI_IE8lth
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfXzToRPdd9RA7W
 oWOeKCbep5K42z1f6NQZGOpAxtfx8u6KnXzacNXDyZwVINZgYepvCzQgvLwp/T3j9ndXByD4Wtg
 ytWAtcGAePQ0xBwaD3qv1n5roSEIakU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX2t+/zWS2UR+8
 v1eyQnVheh5XPC9dI73sTJQm8FydbYByO8SkF+nJ2cYmLrfk53P1whIrhKBeMLW6jtrUplxUG4y
 eC/5uflt4EnogfvP/o6NRan5oIk1iUPqUMRGmsypEbHax4DxzfVhy4mWb/C+OnkwAn3jH/cYp9L
 4/kGUIfIKu2DhyEpflEJURAjYCb0Jqzcbt315BdzPNEuW6NnjR0QWZeEnCN6tNk/JYy/g+cTGP/
 EH65VRZxITwMTjP7Ky7cLBwAA02/BLAF+Z1nxEAgXrs7+hcPfo5nVTbBGLyhx7BiU2MFDqcUTVB
 wvI7P+sa8nsQtrQtuaWt/v8wkZhMEGp3pJwfA8inK5PVoifHgVZwfEXFbMbIOGHE8VD/OZveBI8
 h/3Ck7L3sYhPY3zsCehu3rSlmaAKUZkVMnys+8E5fgLndF2r9Lqp8nSvbbBPMJJaZ9xMug+rhBJ
 zyTEvS+XqBbzC7SgdDg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038

On 11/30/26 8:55 PM, Luke Macken wrote:
> swrm_runtime_suspend() gates hclk after sdw_bus_clk_stop() returns
> without checking that the frame generator has stopped. On the ThinkPad
> T14s Gen 7 (v3.1.0 controller) hclk comes from the LPASS WSA macro, and
> gating it turns off the macro's SoundWire clock. A trace shows that the
> frame generator can still be enabled when sdw_bus_clk_stop() returns.
> 
> On this laptop the speakers sometimes stay silent when playback starts
> after a runtime suspend. A failure may leave one or both of these in
> the log:

[...]

> +static void swrm_wait_for_frame_gen_disabled(struct qcom_swrm_ctrl *ctrl)
> +{
> +	int retry = SWRM_LINK_STATUS_RETRY_CNT;
> +	u32 comp_sts;
> +
> +	/*
> +	 * Downstream only checks the link status from v1.6 on, where HCLK
> +	 * and MCLK are decoupled.
> +	 */
> +	if (ctrl->version <= SWRM_VERSION_1_5_1)
> +		return;

note:

if (!(ctrl->version >= VERSION_1_6)

would be more robust if say v1.5.7 comes around

Konrad
