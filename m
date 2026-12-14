Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267630;
	b=rojguSU70Z4GYS+2EEuagb7y61t9OpzOc76YDlbh+WgJ+Kzczos0e2lH/QjnRvNEWOI/
	 E+CSkjEQ/jkH3/3Z5z+aKBB2bA0JnOJkKIvEk3BVjT2dC30g8Cm3MrmRsC1oAJTpOHJff
	 Di3qiqVtDFGhjdkEoL3/FIJtTthMzlci/ot+8+ILT97I2z8sTi46HA84xaJmZkt9PJkmx
	 eZInq4eMdyAzcx9r9WPT7yg9U6KgvLyjXD34omBq2R8D3YdNW1gmkafVHwfDs07qtJG1f
	 6VTC/8OhrC/ef1SIPRKFcxkbjB3a8I5ZGk9TyegMeOO7MtEXDlDk0kgzvFFLIF1DKPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8pQqJmuhWcpsN70eEyuI+jaC6GFaELN4rfaGsmPd/W8=;
	b=CMAi4LYumv6K/vx0Wb+ORbc+euEaAaNENRhpTREUqA5XLZ8ut0VQTme1ZaoSAqs/emqU
	 35NWmZttcZKYjBEjc8AyE+NxEjjw+TY+6ko8RzaOEL5vhnYsVDZuxSWsYh0TCpVoyvONW
	 7wyG2nnOAJMzMD3efQNygxUulMAr9sX6wsDRswz1pg0iO2PcbxQt6l+DEoq3ILD3oLZJ9
	 exMFo0s/A5alxHFMHMLmQhkcr9zk70vxGdcPjgkUC5Sk7vtMMEhp8vdKGE22KCujricxg
	 KTA/ysk0tlD0EHNDUGMKYw3G1hbYNMOi9+QFGWZ8GT4zHpa/3g9OhtV1qZ0qLBDugmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaRs8jnT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41DC606A32D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 17:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaRs8jnT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49F4B1F01564;
	Mon, 14 Dec 2026 17:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267630;
	bh=8pQqJmuhWcpsN70eEyuI+jaC6GFaELN4rfaGsmPd/W8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WaRs8jnT/X85szvdoetrszOv4EgqP+MuS5BBEwzsp0obXOjfuxd8r1PKR9QnKY+Zl
	 OWHTOa8l45aqfr8irHjFbnombWmeydh28LZ9bzHQGRfmVl/m6+lwG8w2bNosM4tE7h
	 MNCCm2lrk16oLxs+GIe6ZF1WT9eGau2oCsvETM6Ndac/tZo0rp4L8Lor9Fwcxbgosq
	 vtN25jabYSd/KIw7FIC7x+fpQCWI9LNQKlGcl9A7LZlUSFNmMQQwTeNHopucb1akvD
	 OPKqpfyL89Yyylr6lYnQ8SW19d69orc4EBlHX0gDaCLT9RQBGE18buZ4xXo86Ko5yb
	 yUIS0zZW8XKzw==
Message-ID: <sashiko-outbox-269097@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] soundwire: Remove bus argument from
 sdw_extract_slave_id()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Fitzgerald" <rf@opensource.cirrus.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214165217.368627-1-rf@opensource.cirrus.com>
References: <20261214165217.368627-1-rf@opensource.cirrus.com>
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
Date: Mon, 14 Dec 2026 17:00:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] soundwire: sdw_extract_slave_id() needlessly exported
  out-of-line
- [Low] soundwire: out-of-line sdw_debug_log_slave_*() break per-caller
  dev_dbg()
--

commit fa5966ee32c7aefc697e19b723fdd45d850a0108
Author: Richard Fitzgerald <rf@opensource.cirrus.com>

soundwire: Remove bus argument from sdw_extract_slave_id()

This commit removes the struct sdw_bus * parameter from
sdw_extract_slave_id() and splits its dev_dbg() calls into two new
exported helpers, sdw_debug_log_slave_addr() and
sdw_debug_log_slave_id().

> diff --git a/drivers/soundwire/bus.c b/drivers/soundwire/bus.c
> index 15c66effbf4f4..267a57e9969a6 100644
> --- a/drivers/soundwire/bus.c
> +++ b/drivers/soundwire/bus.c
> @@ -794,22 +794,29 @@ static int sdw_assign_device_num(struct sdw_slave *=
slave)
>  	return 0;
>  }
> =20
> -void sdw_extract_slave_id(struct sdw_bus *bus,
> -			  u64 addr, struct sdw_slave_id *id)
> +void sdw_extract_slave_id(u64 addr, struct sdw_slave_id *id)
>  {
> -	dev_dbg(bus->dev, "SDW Slave Addr: %llx\n", addr);
> -
>  	id->sdw_version =3D SDW_VERSION(addr);
>  	id->unique_id =3D SDW_UNIQUE_ID(addr);
>  	id->mfg_id =3D SDW_MFG_ID(addr);
>  	id->part_id =3D SDW_PART_ID(addr);
>  	id->class_id =3D SDW_CLASS_ID(addr);
> +}
> +EXPORT_SYMBOL(sdw_extract_slave_id);

[Severity: Low]
Could sdw_extract_slave_id() be an unconditional static inline in
include/linux/soundwire/sdw.h instead of an exported function?

Now that the dev_dbg() calls are gone, it only runs five FIELD_GET()
macros on types already defined unconditionally in sdw.h.  Making it
static inline avoids the EXPORT_SYMBOL and removes the !CONFIG_SOUNDWIRE
stub dilemma altogether.

Keeping it out-of-line also means a built-in caller guarding it with
IS_ENABLED(CONFIG_SOUNDWIRE) will fail to link when CONFIG_SOUNDWIRE=3Dm,
since CONFIG_SOUNDWIRE is a tristate.

> +
> +void sdw_debug_log_slave_addr(struct device *dev, u64 addr)
> +{
> +	dev_dbg(dev, "SDW Slave Addr: %llx\n", addr);
> +}
> +EXPORT_SYMBOL(sdw_debug_log_slave_addr);
> =20
> -	dev_dbg(bus->dev,
> +void sdw_debug_log_slave_id(struct device *dev, const struct sdw_slave_i=
d *id)
> +{
> +	dev_dbg(dev,
>  		"SDW Slave class_id 0x%02x, mfg_id 0x%04x, part_id 0x%04x, unique_id 0=
x%x, version 0x%x\n",
>  		id->class_id, id->mfg_id, id->part_id, id->unique_id, id->sdw_version);
>  }
> -EXPORT_SYMBOL(sdw_extract_slave_id);
> +EXPORT_SYMBOL(sdw_debug_log_slave_id);

[Severity: Low]
Does putting dev_dbg() inside bus.c break per-caller debug filtering for
sdw_debug_log_slave_addr() and sdw_debug_log_slave_id()?

With CONFIG_DYNAMIC_DEBUG, metadata such as module, file, and function is
bound to soundwire_bus and bus.c instead of callers like soundwire_qcom,
so enabling dynamic debug on a caller has no effect.  Without it,
defining DEBUG in a caller's source file also does nothing.

In addition, sdw.h guards the prototypes and stubs with
IS_ENABLED(CONFIG_SOUNDWIRE), so a built-in caller fails to link when
CONFIG_SOUNDWIRE=3Dm.  Making both unconditional static inline helpers (or
macros) in sdw.h drops the exports and stubs and fixes per-caller logging.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214165217.3686=
27-1-rf@opensource.cirrus.com?part=3D1
