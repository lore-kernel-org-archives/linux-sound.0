Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655896;
	b=mLUbj1DkzkfAjRZnKi8FPvMw2bGP6TaXse78pDtpTMrFct0JWmkm3YvijtkVHnEMWGuI
	 HMC5+yMhKIDunmltBGxr49a3p1Ro5ml64n8qpq5nDRfA4Nqck5BhRQIMf7xoc9lvUk/gF
	 i2DpqF762ZeHrPgj4QqZ8ha9xlzWl/puYJDjItJP9JhwUGeWL4KmFk7384I+ZKamhmpYD
	 24mWt6t4jreFCZBerUhW/YF7QVZ4CVE9FIpnEdNQE+XPffEf9pX8jLME3twDUYQqsLtv0
	 m7+F1XSGddzewm5w5h2hdZhvh4OWO8cgeugUT4WuU8IovtHJXZNvNZfMYhC99wufBpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=M7YIoPODC9Wtv0CenGyoHbJp0IQ127KYNHvA/SZIy20=;
	b=VLOKgE++yt4zXfJwfzJKHmuzqelmDL114ey3QaOKNJ5gg6iYkyoGGcQQNPh4B5/qpZsv
	 14FKYxTx9e+EORkNHW7+4WgWwwQNYEx32er4u3XRaTybtMyKIxwglslaICtReJppleWcQ
	 0bsd5QC3813l992xshENnOo6sk3aRXKFfAJDg4j5ARPPhCHJrOPvVxtwFjPAg+QhgNHME
	 eK8v8Y7Qdgt9Eei0S6z2u5Jyzwf1as67rtEzBb6F6g+d1YlPTrgsai+J0+VXpRJ+jgtEe
	 Y99EOPFjsxMFAFm96qTJX04VhEiFjaI4okq71Q7SEWse6XyQlO0O2Mbd7pTdl++W8Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGA7XhFj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EFF606A68D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGA7XhFj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 816A01F00A17;
	Mon,  7 Dec 2026 15:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655896;
	bh=M7YIoPODC9Wtv0CenGyoHbJp0IQ127KYNHvA/SZIy20=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VGA7XhFjcgryM/MORMmhluvPiLNTRt35ogUTE43Qbuzx8NpW1xAv11NbLj19baNsp
	 WApUGE/mCh0GI6uY2s76mfW+HNatXuzp+AlKrpjVQesDHX6Cp/dk0CyX8MH/F56LhK
	 c/kZbZdU+kHn1oYJ/RrGTRg7uVE9eW1+hT0RCR7M4Dzbk+45OzPKGp9FYY3q2aKCvV
	 jz/pLCFobQh4Ch4dO2yF7x4C0rcbzPoEeSDyaIvPsbfnAB+oCV8GccuTB5apzxQsYi
	 lNmIV4CtqruOo755GBT+rBVjobUaNLw01Dq/8V7T5z/AHByieDHu9ok82iEEg2wxyf
	 Vlum+5O0AwnDg==
Message-ID: <sashiko-outbox-254313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] soundwire: Add a helper function to indicate a
 device will detach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charles Keepax" <ckeepax@opensource.cirrus.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261207142447.2405389-1-ckeepax@opensource.cirrus.com>
References: <20261207142447.2405389-1-ckeepax@opensource.cirrus.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:04:56 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] soundwire: unlocked reinit_completion() races in
  sdw_slave_signal_unattach()
- [Low] soundwire: sdw_slave_signal_unattach() overwrites
  unattach_request bitmask
--

commit b947c8ce7c95c434d117d6bf41418eef36376241
Author: Charles Keepax <ckeepax@opensource.cirrus.com>

soundwire: Add a helper function to indicate a device will detach

This commit moves the unattach request bit definitions into the public
SoundWire header, adds SDW_UNATTACH_REQUEST_SLAVE_RESET, and introduces
sdw_slave_signal_unattach() so peripheral drivers can reinitialize the
attach completions before triggering a reset that detaches the device.

> diff --git a/include/linux/soundwire/sdw.h b/include/linux/soundwire/sdw.h
> index b8f5ad39e9b37..6b220afbc1656 100644
> --- a/include/linux/soundwire/sdw.h
> +++ b/include/linux/soundwire/sdw.h
> @@ -25,6 +25,13 @@ struct device_node;
>  struct sdw_bus;
>  struct sdw_slave;
> =20
> +/*
> + * At the moment we only track Master-initiated/Slave-initiated hw_reset.
> + * Additional fields can be added as needed
> + */
> +#define SDW_UNATTACH_REQUEST_MASTER_RESET	BIT(0)
> +#define SDW_UNATTACH_REQUEST_SLAVE_RESET	BIT(1)
> +
>  /* SDW spec defines and enums, as defined by MIPI 1.1. Spec */
> =20
>  /* SDW Broadcast Device Number */

[ ... ]

> @@ -1218,6 +1225,25 @@ static inline int sdw_update_no_pm(struct sdw_slav=
e *slave, u32 addr, u8 mask, u
> =20
>  #endif /* CONFIG_SOUNDWIRE */
> =20
> +/**
> + * sdw_slave_signal_unattach - Signal that the peripheral is about to de=
tach
> + * @slave: Pointer to the SoundWire peripheral.
> + *
> + * Inform the core that the peripheral is about to detach from the bus, =
this
> + * is usually due to some implementation defined reset mechanism. After =
this
> + * sdw_slave_wait_for_init() should be called to wait for the device to
> + * return.
> + */
> +static inline void sdw_slave_signal_unattach(struct sdw_slave *slave)
> +{
> +	if (!slave)
> +		return;
> +
> +	slave->unattach_request =3D SDW_UNATTACH_REQUEST_SLAVE_RESET;

[Severity: Low]
Should this set SDW_UNATTACH_REQUEST_SLAVE_RESET with |=3D instead of
overwriting slave->unattach_request?

Now that unattach_request is a two-bit mask, a plain assignment here (and
in sdw_clear_slave_status()) discards the other reset reason if master and
slave resets overlap before sdw_slave_wait_for_init() clears it.

> +	reinit_completion(&slave->enumeration_complete);
> +	reinit_completion(&slave->initialization_complete);
> +}

[Severity: Medium]
Can these unlocked reinit_completion() calls race with bus status
handling and active waiters on slave->initialization_complete?

sdw_modify_slave_status() updates both completions under bus->bus_lock,
but sdw_slave_signal_unattach() reinitializes them unlocked while leaving
slave->status as SDW_SLAVE_ATTACHED.  The caller then blocks in
sdw_slave_wait_for_init() before the bus sees the detach:

CPU0 (driver)                   CPU1 (bus status)
sdw_slave_signal_unattach()
  reinit_completion(...)
<triggers reset>
sdw_slave_wait_for_init()
  wait_for_completion_timeout()
                                sdw_handle_slave_status()
                                  sdw_modify_slave_status(..., UNATTACHED)
                                    reinit_completion(...)
                                      <-- reinit with active waiter

Calling reinit_completion() with an active waiter in do_wait_for_common()
violates the completion API contract.  If a concurrent waiter passes
if (!x->done) right before reinit_completion() sets x->done =3D 0, x->done--
underflows to UINT_MAX and lets later waits return early during reset.

sdw_handle_slave_status() also completes initialization_complete outside
bus->bus_lock.  An in-flight attach can re-complete it right after
sdw_slave_signal_unattach(), letting sdw_slave_wait_for_init() return early
while leaving enumeration_complete cleared for sdw_program_params().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207142447.2405=
389-1-ckeepax@opensource.cirrus.com?part=3D1
