Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738393;
	b=BhacdTUR2qhKf0SiwipkNvWxIKmMT+VVqxHicxNjSAxBApX54lSlw0q5kM7n58LWZ0zE
	 t+q7986KAfTDVa0hSCd2+aLT4572bIMtWsD2dFjwYEMRKLQLQhoWxnWWM1fEhrdJ4/5wC
	 C70FyzZSiERWbngAkY65h/ltheQeRUQIIZFOe13OVY86WiMVQ9zMEcYAwRVEikMvbs+86
	 uhcfDTGbHJDin4LhZDEhfUnuK77MZI0iyo8EuE1JEtIBwneLodP66YwtVoELrzdtACK8e
	 /P3BsTTMpS9QuSDyRSp4OFLDwblLt2AoJWdl1oTFks7mrdeVhad37KoTrGqsxtrTP4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738393;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ySRFNnETg303Zs4ZeJ7Iz6UieCpx1dQxoGAIsqITWBM=;
	b=TqgrPhBJ32/GvBqWuP8SkmB+TOmArjPZcxPeipFju/objTfd1gkhTnY3zhbHUHzKraaU
	 NVdespMDOz6lhG8GBVJLTeFzyKrSoVHfk7OPDEIG23Nsg8WTklUCj+LKsfVUd+C/xIKgZ
	 OQUye2Vb0Pu/lW10QFDZhqs+TB36HRrITZVDPJSU1Aw/LLGJH3RwpcENX3rFfL/C+xCLS
	 Tl/5BTQJGWHKqnNeBfb6XHMVN6tliqv4sydHu+oGE9+lNN9ydEBKWcpuXbeaslGjGywD8
	 j+w80BP6CnkhTfmAyG5C6EoviFc2JxhY4r3dPJ+slonAUThJysBgqmjmCQspwcP2hjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKp7g7rx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9027F606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 13:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKp7g7rx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E26D1F0092B;
	Tue,  8 Dec 2026 13:59:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738393;
	bh=ySRFNnETg303Zs4ZeJ7Iz6UieCpx1dQxoGAIsqITWBM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UKp7g7rxxHuOl/naOBDeLXj5W/RL3V+K74D4pythW+Ool2ZOW6hz0AFRsAadrrB8W
	 y8m5FS67V3RrlExj5CmSH/JBAHpDigUM6BkixISaNbkVyeovbkZqhW1TtYb6X3aAYl
	 PblPjZEHXrs+kuKCbAOdt0SjTxFhxeYsSprGv4Y6x0W6SwT484iBNPi0kDP3TKPMVD
	 mRo6q7NRcXfFCRV9hKGTNXmv8db1pfQNwyP1WWo1BUlHy+hc+Q1XrHxTVdmGERkeYB
	 cqLOUw3hnwhKPFhpVfQZWzeLywoEGhZOcPDFMYbMZIaVGhv/gVneLzqIaEBgnS58tJ
	 9TYeCff0Z4hyQ==
Message-ID: <sashiko-outbox-256698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ASoC: SDCA: class_function: mark PDM data-port
 terminals
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208134543.76920-3-srinivas.kandagatla@oss.qualcomm.com>
References: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261208134543.76920-3-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 13:59:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: SDCA: PDM stream leaves PCM bps in
  class_function_sdw_add_peripheral()
--

commit 76923f7a49ad527fd9c3b708bab71a090b313b3d
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

ASoC: SDCA: class_function: mark PDM data-port terminals

This commit sets sconfig.type to SDW_STREAM_PDM in
class_function_sdw_add_peripheral() when the DAI corresponds to a PDM
data-port terminal.

> diff --git a/sound/soc/sdca/sdca_class_function.c b/sound/soc/sdca/sdca_c=
lass_function.c
> index d0b8662133faa..952733f3d2c2b 100644
> --- a/sound/soc/sdca/sdca_class_function.c
> +++ b/sound/soc/sdca/sdca_class_function.c
> @@ -142,6 +142,9 @@ static int class_function_sdw_add_peripheral(struct s=
nd_pcm_substream *substream
> =20
>  	snd_sdw_params_to_config(substream, params, &sconfig, &pconfig);
> =20
> +	if (sdca_asoc_dai_is_pdm(drv->function, dai))
> +		sconfig.type =3D SDW_STREAM_PDM;
> +

[Severity: High]
Does leaving sconfig.bps at the PCM container width here still fail bps
matching in sdw_config_stream()?

Unlike what the commit message describes, sdw_config_stream() does not
inspect SDW_STREAM_PDM and unconditionally enforces bps equality:

drivers/soundwire/stream.c:sdw_config_stream() {
    ...
	if (stream->params.bps &&
	    stream->params.bps !=3D stream_config->bps) {
		dev_err(dev, "bps not matching, stream:%s\n", stream->name);
		return -EINVAL;
	}

	stream->type =3D stream_config->type;
    ...
}

snd_sdw_params_to_config() stamps the PCM format width (such as 16 or 32)
into sconfig.bps, which sdw_stream_add_slave() records on stream->params.bp=
s.
When qcom_swrm_stream_alloc_ports() then calls sdw_stream_add_master() with
sconfig.bps =3D 1, sdw_config_stream() returns -EINVAL and skips master por=
ts.

sdw_config_stream() also overwrites stream->type with each later caller's
stream_config->type.  Should this branch also set sconfig.bps =3D 1 for PDM
terminals, or is a matching SoundWire core change in sdw_config_stream()
missing?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208134543.7692=
0-1-srinivas.kandagatla@oss.qualcomm.com?part=3D2
