Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147912;
	b=hPNmLE7FcLJejl0ZHepmTKra3yAcQibzmXR4PPGFhDrvCzpU9cPmnsh5DqzdQ+ANWYuw
	 gEmnyyKd7IzzJ6gMiWuNA4+s+Z2HEQ3TQil5FAx22Jjz8YcXMZy29HHORP/J0uIekzq81
	 MvZ3oNyC7DFoC/1Pz7FraikCIYDhZL9BGdT9iue7LR/P2B3ow4DH3kKx8Aod3nrF3oN5g
	 sWvqHjbKUIKatfGIhjJo1LFz/zBkpszdvdWO6VQjlREuya+VTI7ArhoqdNtiSr3P/kNDk
	 P/lZC3XycUtBlSZPvBUuvr8xkSqvw4+OZP0c8Q+/ZMu93RoLzZ6GbpTEC8h+kdi0ACQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HanklDh0FxWShynamLjKjKmCdQ+FEgmvoEvlJNxEsn0=;
	b=E7m+V2C5xKbHwh3eA32sILy8SgjwKaw9fHrUQ6fFmPRYwcpjaOQwpMkF+jbvOKeM6EVl
	 rqinHhzfAPzlOkZuXdZDbjbzss+NZmvJMPqvSKi83biPqoIV590M5cGa/nT5my4h+px4P
	 o1H8G6qxz5I+46Rd1osIh5m8E1O//57GYn7JpOsPZ5Nk4PRhy39cWZC4qB902dQptcVTE
	 GGzkBPzI8o2hNs7UUNJ13CCfsvVSLq4Wb4ETgPUdk0wqnL9pP/EdggiU7v8UlIv0/DCWD
	 QGWVgycfmn+XXDQBitK8Cj5xjGZxxpZZLkaRrPILJ8wJoVW24JGOTs5+tGJymdEtBzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pwYgYqdr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DN5hRzxd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56F9606A322
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 17:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B56F9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pwYgYqdr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DN5hRzxd
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7ORb1719900
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 17:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HanklDh0FxWShynamLjKjKmCdQ+FEgmvoEvlJNxEsn0=; b=pwYgYqdrQ5ym14R5
	+S5IF9VFo+o7VWn6DTzuKZzmGwHew2O/QYm83i4MK/QaOpD4PS7lJUI8Wjh73pvP
	0ne+CdG8eAkvQBsIiOPE+DizzzBs+N2A7doeZKNvM+XgVDgsPbu/AWsfDvLw+qr0
	4ES3LaUsSjB9XVZ+4sxDv0ebL1WgCcoanY+4IVX9hali60DqjT4hNBoM+zuSEMua
	NoG0YQkSU0AmfSOsf4tWZJxRAbFQrtMAx8gRGGPRLnbAIAa1nV6bXD4xRge1I+Eh
	E1VbRylJzIjqvoFI24ae9L5edvXvdWgh3WfRwgvvu+QvLWn22/GNAVsrg2fUhfB5
	gp6I3g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvgadf3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 17:58:30 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so13369550eec.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 09:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796147909; x=1796752709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HanklDh0FxWShynamLjKjKmCdQ+FEgmvoEvlJNxEsn0=;
        b=DN5hRzxd9kzUTotBTLFxgdov9hvG+X2eCnYIL0WiOuRy9bY08gdy4zqWB+fdnj0JxS
         U/Yx0GiO0iT+tJB9TN5lRRwwbWvEaeLQ/ckKqQYLWUWHULkHYXZle6Oe9aFvA0O40gpx
         LupRJ22/eggC/ZoRUznlWMCyOSfi1yYwAXqoc22udE13I9tHUqpPPMU4+1/QkFjXy4hm
         4OwHYUbXU9+l6K6IqIh6ccvgnbeuuvuuEsw46vtA1BCoomdCBbc3zSDGbs+qlsZ0GHLy
         KDZnNccUJZmHxxYebQ1X7HjkzWD/Qmwidd3TuViGkq+yFGYeL6N+qHbuNxzfzMSCVJDU
         QF8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147909; x=1796752709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HanklDh0FxWShynamLjKjKmCdQ+FEgmvoEvlJNxEsn0=;
        b=GG7s2Sgxf0BE3EPcDDLzNRqvySDwpJB3AjFwy3n/eZgYpLZrBkX9NKtxw95hyyXLJd
         FIaWZKGQGFmRSUPHiZNoFz6a46FYmzI+JEmjG5B80b9rH9tD5S08zLGI1NawSdQC3JBK
         5tH+Gewn8mNvewaxNSXac05DHqxrKQGNz6dHLKSj4ZSG5jxosGeCA8WYTGHCAbikwv3s
         MaNRBW3DENM3vDGbFCTBCD55TuvIGOF/Kix4JeoDVG7gsjAsIcbMGUV+4sBuz2COS6X7
         IGF5DH5K8rwN+LjEyXmghSN5qy4mIc68ymX/WnTblqyFFTdZt3sJDLycnNrcrlanP4/n
         aOBw==
X-Gm-Message-State: APuU4Z/ark8we57WgObTZgdVU4PofyrH1kAWYNaz4tcHXQeuIysT7rW4
	T4OFE70OqvIdhxgewNGW6UX1oYaNKNQNCMII1LlJMt7GAR6/c9q1TeUnPdKdw7GWdwvIBau/H1R
	t0CzAh0k+ADRPeB5dGN679WDokgU1GRLTfOCjYL5UvMs56OV/0j/AdU7XlBpdWyWD4g==
X-Gm-Gg: AZFdTZeA2JwxHhs+I0NLPZqvu9VDhSKpCDDyi683D7UOlyYS5ML5jXHPiWw5mhPBNga
	Ql8CeUSJH1uoQPMI3rl4HfzNxv7DRsO3FQW1mjUrrJAFh2o7zG8ftBq9Pe/bJev7pV2pOsJvMjI
	L+zS79cmGnfSqn/XKxuge4Lohqcb1VgjhHc7hRyLUgcDjnh1iXuz3u47zLCePBys5UmP8vSyvEG
	GuujeHokn0xSlKCD39Xdp8gUvO+O4pHflSLJGubSwZia34zsPgypHu/pNDJssbHZbmXthqKQCBt
	lJ2ZaimSc1ZdpNcjx56h/nddMDIAZ43j1bdFexqO8Ankc/TQGZ6qcjl92a3GSV6KFqSwjcOXIXN
	lW7Y7E4iWx969qVbSd3F6C8IBdaEOmQ5BCxd29sgaB37jAkg5egjzBGESNnwxU4Kp/mgetGbXBZ
	Y=
X-Received: by 2002:a05:693c:87d8:b0:386:b896:319c with SMTP id 5a478bee46e88-386b8963d3amr26175029eec.35.1796147909341;
        Tue, 01 Dec 2026 09:58:29 -0800 (PST)
X-Received: by 2002:a05:693c:87d8:b0:386:b896:319c with SMTP id 5a478bee46e88-386b8963d3amr26174986eec.35.1796147908614;
        Tue, 01 Dec 2026 09:58:28 -0800 (PST)
Received: from [192.168.1.5] ([122.174.131.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm139743356eec.11.2026.12.01.09.58.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:58:28 -0800 (PST)
Message-ID: <e9bf1c5b-d193-4739-b227-f4b4e39b155c@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 23:28:20 +0530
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
Subject: Re: [PATCH v8 0/9] ASoC: qcom: Add shikra and Hawi LPASS macro
 support
To: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
Content-Language: en-US
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
In-Reply-To: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: oc2TptM8MxnNQUZHcp62-2Uh33l7e8xo
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0f0ac6 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=8tQdC96mLMEc35AQ+/utVg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=iox4zFpeAAAA:8 a=JBpPHGQ_e1OOPONcFW0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=FO4_E8m0qiDe52t0p3_H:22 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MSBTYWx0ZWRfX/Ui52Tkdcoco
 hJR94ZOJ/jPN3EFXTYZrXDf1JYL6B+2Dl43q+bnud/d19DOmOyP2IuE487fRzFs9kk0L6dlUgMR
 muzDZP6XleViTqO+uXQnPKqV75VBeORyKavRlk9QF0Zw2yG8Vp6m1q2PxpEQbPr6tInxbjflYaZ
 FbgnS+j4RriIKUx+lwkV5MvATJwf8x0KEJ/LYuCZMJ4zaYUXXbDsnmdecwMrdwN8WJNXSHNfjek
 /oWxztzlJb/8ZfihALJR6oaBvFRB7HeJ33Ub26O2h1Cv3uTaHj7a+1BiDJRgCI3YN1zQwIWW/Aj
 7CIx8e6qQwOQX9jc34w+4ZCncOkQxmUBvJwztYlMnDxI++S4/JhBoseAqGI2Uu5CUMoKUyqzC0a
 aITASlMmforH2gPV+ZFnJmlKb3zstHtdp9+ni9gQVjethRPFOfFVegUlCz0ibEPQx0ABj8zxJse
 lJ+U6vuVInllKvMKCFA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MSBTYWx0ZWRfXwc2Ati/LMpnN
 1p6t4vkCO3p+wdI0Us6OB6JluYNUVkTq2m5xrFTFckuXPR/B8Q5kBkupoH2/hvkQhwp+1Gl0lUb
 y9ILrXQYxMjzKlQa1O862OGCufJBsZQ=
X-Proofpoint-GUID: oc2TptM8MxnNQUZHcp62-2Uh33l7e8xo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010071

Thanks for the Patch rafi
Tested on shikra-cqs board, Working as expected.

LGTM,
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Tested-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>


On 12/1/2026 3:03 AM, Mohammad Rafi Shaik wrote:
> This series adds audio support for two Qualcomm SoC platforms — Shikra
> and Hawi — by extending the LPASS codec macro drivers for version 4.0,
> and by adding SoundWire microphone capture support to the VA macro.
> 
> Shikra (LPASS codec v4.0)
> --------------------------
> The first part of the series targets the Shikra platform, which
> integrates LPASS codec version 4.0. This is not backwards-compatible
> with previously described compatibles, so new DT bindings and
> standalone compatibles are introduced for the RX and VA macros.
> 
> Driver changes include version detection enhancements (including a fix
> for the missing v2.9 version string in the common helper), FS counter
> bypass programming required before the codec is enabled, and a v4.0
> specific regmap configuration covering the additional adaptive filter
> (ADPT) blocks at 0x0800..0x09a4.
> 
> SoundWire microphone support (VA macro)
> ----------------------------------------
> The VA decimators previously only supported DMIC inputs. A new patch
> extends them to accept SoundWire microphone (SMIC) sources as well,
> updating the ADC_DMIC_SEL mux programming to be resolved at decimator
> enable time rather than at mixer write time, ensuring correct operation
> regardless of the order in which userspace restores controls. DMIC-
> specific HPF programming is skipped when an SMIC source is active.
> 
> Hawi (LPASS codec v4.0)
> ------------------------
> The final three patches, add support for the Hawi (and Maili) platform
> which is based on the Bolero LPASS codec v4.0.
> 
> While v4.0 shares the same RX and VA macro register layout as the
> existing v2.5+ path and reuses those helpers, the TX macro is based on
> Bolero v4.0 — an extension of the v9.x TX macro that adds a port-select
> stage in the SWR microphone input path and an adaptive filter (ADPT)
> block. The ADPT block must be disabled before a decimator is enabled;
> this is gated on a new has_adpt flag in match data since the register
> does not exist on earlier versions.
> 
> New DT bindings document the RX, TX and VA macro compatibles for Hawi,
> noting the clock differences: the RX macro uses the 'lpr' clock rather
> than 'macro', and the VA macro takes an additional 'heartbeatpulse'
> clock sourced from the LPASS VA CSR rate generator.
> 
> Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
> ---
> Changes in v8:
> - Enable the VA macro heartbeat pulse and the RX/VA macro LPR clocks on Hawi.
> - Fixed the issues reported on Sashiko.
> - Link to v7: https://patch.msgid.link/20261123-add_shikra_support-v7-0-7bf3aa089fc6@oss.qualcomm.com
> 
> Changes in v7:
> - Fixed the register mask to use the correct value, as reported by Mark.
> - Dropped v4.1, as Hawi and Shikra both use v4.0 with the required
>    board-specific configurations.
> - Handle FS control and ADPT control through board-specific data while
>    sharing the same v4.0 version.
> - Link to v6: https://patch.msgid.link/20261106-add_shikra_support-v6-0-2cda302237cc@oss.qualcomm.com
> 
> Changes in v6:
> - Clarify the LPR vote naming and document why Hawi uses a standalone
>    compatible instead of the SM8550 fallback.
> - Reorder the Maili/Hawi fallback before the SM8550 fallback.
> - Link to v5: https://lore.kernel.org/all/20261014-add_shikra_support_v5-v5-0-fb9f0667e613@oss.qualcomm.com/
> 
> Changes in v5:
> - dt-bindings: rx-macro: drop the redundant clocks "minItems" from the
>    shikra conditional, it is already set at the top level suggested by
>    Krzysztof.
> - va-macro: shikra: do not hardcode the codec version in match data, read it
>    back from the hardware and cross check it against the registerlayout
>    selected by the compatible, reported by Ajay, Sashiko.
> - va-macro: SoundWire mic: do not let a write to the DMIC/SMIC mux that is not
>    part of the active path reprogram the shared ADC_DMIC_SEL bit of a running
>    capture, reported by Sashiko.
> - va-macro: SoundWire mic: clarify that only the HPF zero gate assertion is
>    specific to the DMIC path, in both the commit message and the code as
>    suggested by Ajay.
> - Add device tree bindings for Maili.
> - Prevent duplicate registration of TX DECn MUX controls as suggested by
>    Mark.
> - Add v4.0-specific regmap_config and default register table.
> - Link to v4: https://lore.kernel.org/all/20260922-add_shikra_support-v1-0-6c6cb6444caf@oss.qualcomm.com/
> 
> Changes in v4:
> - Added three new patches for Hawi / LPASS codec v4.0 support (DT bindings,
>    TX macro Bolero v4.0, RX/VA macro v4.0)
> - Fixed all issues reported by Sashiko in v3.
> - Link to v3: https://lore.kernel.org/all/20260917-add_shikra_support-v3-0-fc0e79c341aa@oss.qualcomm.com/
> 
> Changes in v3:
> - Added Shikra-specific clock constraints for RX and VA Macro DT bindings.
> - Restricted clock and clock-names properties to align with Shikra hardware requirements.
> - Removed dead code from patch 3 of v2, as suggested by Krzysztof.
> - Replaced open-coded checks with a flag-based conditional for LPASS
>    codec v4.1 specific configurations.
> - Reused existing SoundWire microphone widgets, as suggested by Srinivas.
> - Switched the regmap cache type to REGCACHE_MAPLE.
> - Link to v2: https://patch.msgid.link/20260910-add_shikra_support-v2-0-fdd2129c696c@oss.qualcomm.com
> 
> Changes in v2:
> - Updated FS CONTROL and ADPT only for version 4.1, as suggested by Krzysztof.
> - Addressed Konrad's review comments from v1 by replacing magic numbers and
>    lower hex reg values where appropriate.
> - Link to v1: https://patch.msgid.link/20260608172023.2965292-1-mohammad.rafi.shaik@oss.qualcomm.com
> 
> To: Srinivas Kandagatla <srini@kernel.org>
> To: Liam Girdwood <lgirdwood@gmail.com>
> To: Mark Brown <broonie@kernel.org>
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Jaroslav Kysela <perex@perex.cz>
> To: Takashi Iwai <tiwai@suse.com>
> To: Krzysztof Kozlowski <krzk@kernel.org>
> Cc: linux-sound@vger.kernel.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: devicetree@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> 
> ---
> Mohammad Rafi Shaik (5):
>        ASoC: dt-bindings: qcom: Add Shikra RX and VA macro codecs
>        ASoC: qcom: lpass-macro-common: Add missing v2.9 version string
>        ASoC: qcom: lpass-rx-macro: Add shikra compatible
>        ASoC: qcom: lpass-va-macro: Add shikra compatible
>        ASoC: qcom: lpass-va-macro: Add SoundWire microphone support
> 
> Prasad Kumpatla (4):
>        ASoC: dt-bindings: qcom: Add Hawi LPASS macro codecs
>        ASoC: dt-bindings: qcom: Add Maili LPASS macro codecs
>        ASoC: qcom: lpass-tx-macro: Add support for Hawi
>        ASoC: qcom: lpass: Add support for Hawi
> 
>   .../bindings/sound/qcom,lpass-rx-macro.yaml        |  39 ++
>   .../bindings/sound/qcom,lpass-tx-macro.yaml        |  23 +
>   .../bindings/sound/qcom,lpass-va-macro.yaml        |  40 ++
>   sound/soc/codecs/lpass-macro-common.h              |   8 +
>   sound/soc/codecs/lpass-rx-macro.c                  |  29 +
>   sound/soc/codecs/lpass-tx-macro.c                  | 586 ++++++++++++++++++++-
>   sound/soc/codecs/lpass-va-macro.c                  | 473 ++++++++++++++++-
>   7 files changed, 1165 insertions(+), 33 deletions(-)
> ---
> base-commit: 8cb402ec2c746f32b17e1aab14e900e7e45cb025
> change-id: 20261106-add_shikra_support-d4baa39f4442
> 
> Best regards,
> --
> Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
> 

