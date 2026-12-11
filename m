Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980072;
	b=3G0C4X6Zbx0ex0aW0PoxrqokHRmReYEUSQqzUIA/vb1J0odUASziCQX1Y21suUgyv1zU
	 6NNTA+FG3SIow47w/6nxT08SXYAhvKKaqhA6XzgmI0+ITz8b0uTT1ESDTocfCtJ1AamKt
	 MoAnx6zaGSNkjQYDQKdJvsdceiEemFqRbv3JZFJ14KLIePcc5/fMCLvhkG/FS9uCt0ma8
	 Eb5m9a5axlvJKgv4QUlYOKSNdWsLe56fUvf54+40zgTgw7Ad21l19cyRP3BwxJt7fiKUt
	 sxvY10s4r2s7yCEPstrY/FYsE11ocST6Mhl/OC0lSOWyYOQYdvz1OLFD7aUEK4tHwdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980072;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
	b=ovvBF+GoMiy6nRJE/xWlbQ3hpkjnJPe+j2O3e5mLOJlQ0bkpjkeu4zQ/unbHU7ffhGNk
	 szfo+1HI5uHhrpsMqIyQUnEUlaFeOzAybSTbnRzC/3khzV5Wp3mgyXMsFi89KLNk1KOWf
	 haOaiixXyxxrK4eyQ5s7QSYtb5pymkIBJzSR0IaKAsoqySCxzZrYlHTmYmbnjLGHF9qUy
	 +NfKj+xD7fxBCJjUxULHjJpFs2kiAaYs1uCul0EIbIs14EiM5/QIhpzxDWvsuYb7Yef96
	 aLfZ28fvs0DA2Bj6pODc4ym6DuVMJfmKMt1l7SHjEY55SvLXTNs2eS1rpiPzo/2hOTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBXcG7j9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bOBH9/lJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3A2606A325
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 09:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B3A2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBXcG7j9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bOBH9/lJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pOtx3882587
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 09:07:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=; b=PBXcG7j93uB6bN+l
	rjGAmcFjnath1LHLKZIrxV0HkADdNhd4y4H8JTW6s3Ec6nZMS9npdXs52Q+frx12
	dVad/v0sihkpAgy8rLZzMJoLaLfjOKjUZ24nUCWnydwLHJyPjLNfgSWlwkJK75pt
	ztL0TEy80jBiQ+r8NEDJQK19xq2acIDTXqawNCNP0azISglFn2Zi0DSBSM3J3fRF
	/nlqNBQ6SHAA+JEpHsZ4av1Vgk6cgRDwpwaZRiACTdy3w/YkWcscIJ3Uv6a/2rTW
	V6EHp3vJ/bfeWTtNAYBUKwUtAG5meJ8aFskQTYxqiSxZUjVVN4ftdTGI+sIMtGDx
	OMXlGA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv0khm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 09:07:50 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9210ad74fdeso12354546d6.0
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 01:07:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980070; cv=none;
        d=google.com; s=arc-20260327;
        b=JTGaNluPPGXM0WdNUQnYMOkSaM8ijYUAIvfVO3HW4FWtmGIJanVwQz8sUx2HuRCjN+
         EkU3lVSEKaKA1dDtu46lAUAxv2uPulLe5NEKMhXGeyK1zyhXgeL/rEpRybLquxFNDE2X
         2QBrrDrOhwmDaaDTC9iobsFElY7PkqWYfCcHcRNveMS1ubgUJkaw3B+zRK4cwHHsawv1
         qKsuCc0Vjj9YP6OnqqIFebzZC4Yigzd7nAf0d0tX2udT32Nl7qrv+tsqmZtmJiKujkyk
         EjI/+Q2ZneKk1QOpURJXrxNA2evSDsj0xAJ3t2f0UM98p1y2csOik6/LnXsFlZGV5NnV
         4Q8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
        fh=rSDhTTfUYa+t4NHAHF2bQtbDsfrKLlIWO4c4J0q7d7w=;
        b=ieokZN9ZOcM5SLDwmNjV4WUglDG6bobir6lRPzQ0P5ssRz47t1HUPqax/U2mZV7J+5
         sRY4zLOuVc4olURlUPelzIm6c4AsRAv4R2K40etE82xr5xijZlub4VY5zFGdBGUOekGX
         6hvuLrYmDSdZNsp05/0y4OGCElG8YjP6JuIZa7tn5AihBec05u0P+BXa/IOara2FxsVB
         w3nmnwpAb489CdGGk6zR5f/sUewBfF7VIeuqSJY2ySLD/ZjYDC6yzTCsmmmThXwRzKUb
         NxKtbluS3mYxLw6rR8U8DUzMVlKnzlkwN9ckaBC3j9WewYKjJtez4tLVVncj/WKvRTcR
         rtQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980070; x=1797584870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
        b=bOBH9/lJoF05/ZDJbtxpz1Tm/Rx4kQNCK7acewzNhnZRDgOfyiTf4a/iYL8LGxHtUW
         nOUSjVMcgD6pXCsIXfiPa2NkWjuOBw1wCdzOC01q5U3jrvrzfdIyOQrPDyUYgtPii43V
         YuAnOoD+yPjEQFQVoLRVmBrFJbSM5UHcD5pLbmGUh06xBL77hHnth2Ou2dxpQhLKSgOX
         Mwd95C5blq7YcrH4ziCJPeDyH5QeYHKh0zBjsdyeeahnMCbV5c6X/tULDu6iqrBgrhjz
         XIFoBPCzSQbzx7p5u3EkKuzDMeSwtJODa0vL8rqM+EfXQTwdTdvrsVn+mLQg2Fb8Bs9h
         OBPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980070; x=1797584870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
        b=KtzcEApMhmp0Q3yr+3Oid6FYlQIKGxocX2TUQ+AdoQIci9b6SbWvA8S3kJrHbtoQrH
         abph83pV4uNz9BqEGC4m3wvv/XTo7ayTUIFymXBWwahxt9rgMBBpQ0mcx/oAMI1TQDk6
         RTLdL90jSs8Yaieq8ZwVDhPzPFBCoeuu0Ry2lHJysTyUlCvPbT82cco8gBVhsk3eYnSX
         H9Ls/02APEo91lcqcLyVJ7694+anIMoq8saHuel8WF3+gSdRU6rJyoFSX7uuY5KvuGVp
         +uOHhuAFyhmzcgsPvBrM4tB4G5Bh4BHV99424oWEvo/xE1DlAvU3eU1bMXb91hB+1nje
         vmVQ==
X-Forwarded-Encrypted: i=1; AL+hErEztTAjaRdgY4TERdrw3KwdIFAS09hjummOfh7tPnAN4xMzRp6xxedPhrK81SHZr0mIm8C6q0Bpmnp9Bw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGIkIb4JbgMCz+3WcuOBYiaFCu9hc/iapdGH5ls9Ncs98l98o8r
	ZDH0xxbva//il+FdsNpQJtPnr7TmTEUXQuRFp04LPJ3LJV54M+RsG1OrGUrS4novPeam3EmxS61
	wfxRxH3Kva4Pfyp9DHRiLi2u/+ItSiV40MMIXHe96LVf3fs90KGCoNMh3We74lpbHuwbFgY83EE
	z6AwJyKq8VtvcrPw3FrkL4nkGUg5yVAiRhGG4Hzf3A
X-Gm-Gg: AZFdTZfrzh9eAZUoXFwcykJIkZKe7SFoQa7ZQBJp4BsO4SgaWcEtzmwyL684CTpXBxo
	gLTt75jNbprIt2YEDFL9JUyU1kDXAsx6HfbZHUt+7gfy7Ra1BXBQuH8/iT9uK9eK8TMMGcuxLpH
	ODLeCb0hFN/zMIoZ0iyaE1GnGuL5btAWpDa/VNIf/oq5hqWbOLqZiiPGp/2w9wgzAlbFyBhXsTg
	9W30UpyHA6wrNl7nTzJKMl08d1VywoTnRWrJg/ayf0Q4egpI0QpZ3WSSr/uqEOpdu6Lg1c9PDzp
	4OU2ajLvTQ==
X-Received: by 2002:a05:6214:2e41:b0:921:d2ab:4e35 with SMTP id 6a1803df08f44-923e5280815mr25998816d6.10.1796980069524;
        Fri, 11 Dec 2026 01:07:49 -0800 (PST)
X-Received: by 2002:a05:6214:2e41:b0:921:d2ab:4e35 with SMTP id
 6a1803df08f44-923e5280815mr25998386d6.10.1796980068935; Fri, 11 Dec 2026
 01:07:48 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc> <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
In-Reply-To: <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:07:37 +0100
X-Gm-Features: Aa3M54oOuMK3St7EqUU4XGiVD7C7fGV_S3bUUiVjpgu6m_s1wVgOPbbV5tV4LrI
Message-ID: <CAFEp6-2rKM5q4Ntmu0M24igO=dDdnPH3RWK0vvfqE1f-T_NQ3g@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] drm/bridge: anx7625: accept 32-bit I2S sample width
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xin Ji <xji@analogixsemi.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Alexey Klimov <alexey.klimov@linaro.org>,
        dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: -CrZv7HLTTW0xLj4vJfxLd4MVeetSin2
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bbd66 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=0TDyzdgtnJGO0et78JkA:9
 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX7CgvwwwKEy4B
 vsJt60tuk94a2hSrgkLhTCi9kgkGViXI1flAy6ULluEGv1dy75UA4YLKX1mcmiN5cU2w5JO3e0l
 KKZDcstIjWMQAePIAI8IStfU3dc2AS02ZPIuriYH6OWTxz1SrNR7ne+zNZv3veKRxhODSf6iU3n
 ZMErMPs224AjC3NWXao/R2t2lDAzi4PoK51axHVeO5Jm0yFURi+Ss9tZ0Ouboa5CCf6nVd7Y89L
 sN7F4kAhE2KvjxFVfuY+ek4FgDGL9gR8GLqL7p3L6JeB210keB/SOOG+vwnrGZPpr3cERRrbZMC
 S0aNMAnmbR9K6axzlyahqg09nGzINc3j8HTd3Ui3m0P+TcNkPkLAtuaI7yadqva/4SYc/76CKcF
 CfLAwv6mdkR9kqeVIYi4sjfykgzY9kd9POlE3vUrgCcrA77N0nfG8MbYRe53S7Ijxhb/PmwYWV1
 01/Vy0LS8p96Z502seg==
X-Proofpoint-ORIG-GUID: -CrZv7HLTTW0xLj4vJfxLd4MVeetSin2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX+VICJJilUeB+
 gDk4BT95Q7KhfnKSdSwmRaJeoZJWWTQayTaD65AhJ9mds0UwfjjwqKYL5Q0E933JRfXU1n5f2KJ
 d1JHXTx7BmtXip4tyotaC05S9kiuKYw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1011 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110036

On Thu, Dec 10, 2026 at 5:15=E2=80=AFPM Riccardo Mereu
<r.mereu.kernel@arduino.cc> wrote:
>
> From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>
> Some I2S hosts, like the Qualcomm Q6 DSP on QRB2210, run the link with
> 32-bit slots. The ANX7625 handles this: it takes up to 24 valid bits
> from each slot. Right now hw_params turns down a 32-bit width with
> -EINVAL, so these hosts get no audio at all.
>
> Treat a 32-bit width like 24 bits and program AUDIO_W_LEN_24_24MAX, the
> widest word length the chip has.
>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/gpu/drm/bridge/analogix/anx7625.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.c b/drivers/gpu/drm/=
bridge/analogix/anx7625.c
> index c3af88e14f8b..cc76000c0888 100644
> --- a/drivers/gpu/drm/bridge/analogix/anx7625.c
> +++ b/drivers/gpu/drm/bridge/analogix/anx7625.c
> @@ -2044,6 +2044,7 @@ static int anx7625_audio_hw_params(struct device *d=
ev, void *data,
>                 wl =3D AUDIO_W_LEN_20_20MAX;
>                 break;
>         case 24:
> +       case 32:
>                 wl =3D AUDIO_W_LEN_24_24MAX;
>                 break;
>         default:
> --
> 2.56.1
>
