Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423125;
	b=uEuR3456Jj/RzypqrYZi3SpcWjBEE0eS+7ZbCfALzT1TmpGu/2FM85VoBBIr5EmQKitV
	 ZLI3MQLwdYG7keh5Mlx/0A40uF5m3Lmc4ZNIU093VOB2AO89Oy27we9da2Ko1geEbE1Ru
	 m4DqnyjtLeK5I41KNEMfJhezrmcOmCsOwlfq5lYBDQRxz17FTfIIdYtYuXJk2rgEOCW4k
	 Gizv0QQQKMdUn3qHaoYIzFPeJOoVuFivMupm+qi3gZHdcH61N8SarzxaH44sxmKm3DWjL
	 Ocpld5rE9oKcRSrYOPv/giXzpE03ktNMKB/ICTVuexRj45pE2wYKxALPK7kuOLfpbKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=69rwnoMfX5w6wpQnDUgt8h1+GElcDkVtrsAI7hcOSAU=;
	b=GiMkAFa+chdShoZlpGLVr4nceznIVdy/LYSoKODsxkxDKal35GPuPQgzgogA/zfyyQeU
	 s93C9qh+6ZaR7v9QNoNVvbXT8gpuj+6D0FFWk8FSkPg1famoP1EaGheM3bgXuI/VabMly
	 5Ug+bKkn+w4VMnP4nGXgzkHaEBTwZWZT8BGDUxuNm9ToSo0Zxji7OfP1J35gDrEEpvlph
	 vJSpjb8IbRQhjZqdYNCC4J3V6oweFjeyXhiQO8tZzdZvhrgTTsrXleRwBUC3zO4GdOLTO
	 gZVSc1wiZPkbxvfwuujvS6iCBntnG7zIQqe3OLOkUj7NHzvrsbLlqgPol3rzjVPkXKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/7BnfBw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0342606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/7BnfBw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76FBE1F00936;
	Wed, 16 Dec 2026 12:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423125;
	bh=69rwnoMfX5w6wpQnDUgt8h1+GElcDkVtrsAI7hcOSAU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H/7BnfBw64DL0wWJdNXSyDpQYEAJ7CYrzwh2Py6MqgNtm8xFKfX12P1uxgBzX97Ay
	 mMKbYmtHAibmzrjqlTRXcyGVPRT4s6JfDJIryn8p6xtS4/f7VpLTm5mIew10ZmCQ9k
	 VM6oOv9gBsT50EmbDiy15YDqo3KpZXbKsI4k5/rXPq/PJ/KbBsCMxZiKvlL0tH7hG7
	 BipMkVUmdIuDllC/LxTOBvsXgK4qI6o0PWqiXLDd+O51DumC2K1uFSVg80ytGW06ej
	 Osy7US21u6F4Du/7S8Ue9XJBnjioJT9t8dPkD2ruKTsThVAdN1BP7a0HJdRFyc41eU
	 SEJ6KnpFBNTSg==
Message-ID: <sashiko-outbox-272982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] soundwire: qcom: decide on clock stop when
 suspending
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216-swr-qcom-clock-stop-v1-2-7ce09519540e@oss.qualcomm.com>
References: <20261216-swr-qcom-clock-stop-v1-0-7ce09519540e@oss.qualcomm.com>
 <20261216-swr-qcom-clock-stop-v1-2-7ce09519540e@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 12:12:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] soundwire: qcom: clock stop enabled for unprobed slaves or
  empty bus
--

commit fe94c09c8e85b2b706f20dd1c63dc59eb51f6c1d
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

soundwire: qcom: decide on clock stop when suspending

This commit moves the clock_stop_not_supported check out of
qcom_swrm_enumerate() and evaluates it across all devices on the bus in
swrm_runtime_suspend().

> diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
> index a7457cbe961df..c695393fc204b 100644
> --- a/drivers/soundwire/qcom.c
> +++ b/drivers/soundwire/qcom.c

[ ... ]

> @@ -2279,6 +2275,19 @@ static int __maybe_unused swrm_runtime_resume(stru=
ct device *dev)
>  	return 0;
>  }
> =20
> +static bool qcom_swrm_clock_stop_supported(struct qcom_swrm_ctrl *ctrl)
> +{
> +	struct sdw_slave *slave;
> +
> +	guard(mutex)(&ctrl->bus.bus_lock);
> +	list_for_each_entry(slave, &ctrl->bus.slaves, node) {
> +		if (slave->prop.clk_stop_mode1)
> +			return false;
> +	}
> +
> +	return true;
> +}
> +
>  static int __maybe_unused swrm_runtime_suspend(struct device *dev)
>  {
>  	struct qcom_swrm_ctrl *ctrl =3D dev_get_drvdata(dev);
> @@ -2290,6 +2299,8 @@ static int __maybe_unused swrm_runtime_suspend(stru=
ct device *dev)
>  		return 0;
>  	}
> =20
> +	ctrl->clock_stop_not_supported =3D !qcom_swrm_clock_stop_supported(ctrl=
);

[Severity: High]
Can qcom_swrm_clock_stop_supported() still return true before a slave
driver has probed and set slave->prop.clk_stop_mode1?

sdw_slave_add() registers DT child slaves during qcom_swrm_probe() with
slave->probed and slave->prop.clk_stop_mode1 both false.  If
wsa881x_probe() defers waiting for its powerdown GPIO, swrm_runtime_suspend=
()
runs once autosuspend expires and clears ctrl->clock_stop_not_supported.

The controller then enters clock stop and skips SWRM_COMP_SW_RESET and
qcom_swrm_init() on the next resume, leaving the link unable to connect
and the WSA881x amplifiers unattached.

The loop also returns true when ctrl->bus.slaves is empty, attempting
clock stop on SWRM v1.3.0 controllers where qcom_swrm_init() does not
set SWRM_CONTINUE_EXEC_ON_CMD_IGNORE.

Checking !slave->probed alongside slave->prop.clk_stop_mode1, and
returning false for an empty bus when clock stop cannot ignore commands,
would keep the reset path active until slaves report their properties.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-swr-qcom-c=
lock-stop-v1-0-7ce09519540e@oss.qualcomm.com?part=3D2
