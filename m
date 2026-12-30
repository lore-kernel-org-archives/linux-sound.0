Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613617;
	b=tkrEA6dYEPACr30k6a0NB8ZgYJhOqZlu2ylvDDIbEYCZE1Y9s4wKLft5wdyzu6ofV2bO
	 cJjTfMRR+R6eG4MiceNOl5EBS+UYPqVqGN+gxtHCLJlpuAves4Pzu1caqwjhduA8xGfsK
	 ZgjOXhvhIKUagSFNXs7GBFgYIrbbT9m5U0rIpTNa8jlkf1yLb7dTY71fi3yjnzwW2a8jP
	 WTgQDQJs8stPEsDSq+DwjbK7Toc4oqMPmnq+9/hearVoJaG7sHahJM1ZseWz+HbwNhuYV
	 J6vyageuVYsna3YSy+5ngo2HKqqDl0uMbluc3hOUaS6b4/Q52ZQ/OPpT5LtlF1Xe7AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5Jn4PZkvQt3kQlRk43nnyFaJ8YBXUv9xIdEygo58AMs=;
	b=y547czTpdXc7PQ7hZbiVPxVZ+2/kxYMlM8DCUe4PhHq5TERdswAAA6MVUE+YzrTv8tfr
	 iXSOAkD1yAshLJCD1a4eOzDZhGp1fRnNjwB3PNYyLSA9n3XbiXNW8GUwnhMbwJ87D98RQ
	 uwacKW835GiWvHbm3Qal2IgFGdVFdQw8IXphAAxNgQktR8Kv29Sw+O7k1OjNJmyNVJN+l
	 VDLcDAVmcM+kJpZoEd81yUOE+r3YBlYKw2S2XzON3xSw8ViRhr+rTIviUjT8fyFTMiQuA
	 bzI8yKqb/Q+suzupLpzFhl00aZuNoV+gvYfaMZtRhdgHRw5g45gLWpVvlNSZyRT05eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHm1qHX1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8134606A31F;
	Wed, 30 Dec 2026 06:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHm1qHX1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 209801F000D9;
	Wed, 30 Dec 2026 06:53:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798613617;
	bh=5Jn4PZkvQt3kQlRk43nnyFaJ8YBXUv9xIdEygo58AMs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iHm1qHX1d2bfl0liLBwVM5cwZvjfzdojff/4Ssafe/3Ptojhpd8TpOJejhIS8+Xei
	 vloj1QOvXs/vN5/h0m1XMOvdqALdko+pyWrU1FcGvF0Uezx1c38wkICD+7TnT9ip/j
	 fUNINiSlzfpUs/b4Aa7pHH4y2q2yuRWuToXRHgMf50GgExVFlsj2b34An12WivbmoS
	 MuqaTzXJTp7RxnxzffkQfnpZKv2cuUIIVMGJrOkG4zUxje6ronfE+1KotRWiXIbmoy
	 VwQA+nSK8Ozq388uWnVrc22NhyjtFBIZvJmb5KUhsH3G4tQ0w1dZdV6o0+8OJl9Dm+
	 mLWy00KzO3SsA==
Message-ID: <sashiko-outbox-292392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] PENDING: ASoC: qcom: sc8280xp: add support for
 Talos Lyra EVK sound card
Reply-To: sashiko-reviews@lists.linux.dev
To: "Karthik S" <karthik.s@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230064553.2583087-3-karthik.s@oss.qualcomm.com>
References: <20261230064553.2583087-1-karthik.s@oss.qualcomm.com>
 <20261230064553.2583087-3-karthik.s@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 06:53:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: qcom: sc8280xp: commit message contradicts diff on Headset
  Mic34
--

commit 3c5af1d8b2eab1dcd9ae7506252a1504e0ff2360
Author: Karthik S <karthik.s@oss.qualcomm.com>

PENDING: ASoC: qcom: sc8280xp: add support for Talos Lyra EVK sound card

This commit adds machine driver support, DAPM routes, and a device tree
compatible entry for the Talos Lyra EVK sound card in the sc8280xp ASoC
driver.

> Also adds Headset Mic34 control and DAPM widget to the existing
> max98090 definitions shared with qcs615.

[ ... ]

> diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
> index afc8d8f2c8c5d..ce04f95809d75 100644
> --- a/sound/soc/qcom/sc8280xp.c
> +++ b/sound/soc/qcom/sc8280xp.c
> @@ -46,9 +46,9 @@ static struct snd_soc_dapm_widget sc8280xp_dapm_widgets=
[] =3D {
> =20
>  static const struct snd_kcontrol_new max98090_controls[] =3D {
>  	SOC_DAPM_PIN_SWITCH("Headset Mic12"),
> -	SOC_DAPM_PIN_SWITCH("Headphone"),
>  	SOC_DAPM_PIN_SWITCH("Headset Mic34"),
>  	SOC_DAPM_PIN_SWITCH("Headset Mic56"),
> +	SOC_DAPM_PIN_SWITCH("Headphone"),
>  	SOC_DAPM_PIN_SWITCH("Speaker"),
>  	SOC_DAPM_PIN_SWITCH("Receiver"),
>  	SOC_DAPM_PIN_SWITCH("Int Mic"),

[Severity: Low]
Does this patch actually add Headset Mic34 to max98090_controls[] and
max98090_dapm_widgets[]?

Both the Headset Mic34 control and DAPM widget already exist in the tree.
The diff leaves max98090_dapm_widgets[] untouched and only moves
Headphone below Headset Mic56 in max98090_controls[], which alters
control registration order for other boards using that array.

Also, qcs615_priv_data uses sc8280xp_dapm_widgets with no controls;
max98090_controls[] and max98090_dapm_widgets[] are shared with
monza_priv_data and shikra_iqs_priv_data instead.

Dropping the stray reordering in max98090_controls[] and removing the
second paragraph from the commit message would keep both accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230064553.2583=
087-1-karthik.s@oss.qualcomm.com?part=3D2
