Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990702;
	b=REQwKTkRqzP/MWbI0DkqTxL15RXAYIFJAwoQz90RuZFMdqmSIuR/TeQ6e3258NQiDZSf
	 Y3kqcmnWM/gzm2IccjRRFJnORAZr31C5DTgihm1br0ChCug9Ispp6An/9BKdHFEcf/Rtp
	 gmp7x2Kq1BLh27jPJpN6cNd0zEeGdXebuMwxexFbZqa25UZTIzXiZ311TKMD7kXCOe1ZL
	 eBIxgaON0Qi+SqUNqEZk3/cgtQAzKzBdTBj3Jqm/zwm/FVA0LQeAXYGo6O8t+bKGJZqll
	 j9jx4yxZMTTO9smtk2evpR/w14ASwSzZ2SqkcVk/pa5KD6jIlk9TGj22Hfvi13wHDaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990702;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=radJw2slCCFiSAWstXQYm4Ivqu2g0/5+aWVRkAGQKJs=;
	b=zw5amapOwAhENjDqwvt7NOBHadM20cJrazjJzJ3g3UK968rRb/q9irdjPCxQ7oFhNuqY
	 2ZS99AW1gdyjqtPH48KipgdofbK6mw80hJQNBKrdqwf+C+1p4rKceQe7zAgQZ0sxlH0PK
	 OR+lFnJ1keJYpuIoFOOjyEK0iK3AEaiCbPX1/+pEgrHB7WA9aX/ZQ83IJENuc2jD8Aimb
	 +bZ0ScPu3QksNVSI/+0ReaISmZ/EbgD/JyT4oAVTeub9dt3JOZ+lOGLc2bc+/oHMeLhBe
	 DYvuXlj0n8+y5cvPTt4RKjpYOrQPz8TrqYsS2n3RG0BKFYSUFVqBOqEXBD2qn4JXhWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJPdibiN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED52606A327
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 12:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJPdibiN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23F191F00A04;
	Fri, 11 Dec 2026 12:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990702;
	bh=radJw2slCCFiSAWstXQYm4Ivqu2g0/5+aWVRkAGQKJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JJPdibiN4i+zXoNK0hQ1UBkFkxRAyDObJSayfgiP4Yn+Iqw9OPZjiV1jhZ/dyAMHn
	 qytrFglcAasw1x4r5ldZ5osVuXHxaZKEydpCZCketdnqBa3I2+XYpfPCi/TlZUpRAL
	 hTKCeOtb8VkJKfWMsn80W7Fldyv79LYh5k7tx5XJ2y4SIPo3eDfbuco6BUqwxRlkSo
	 YKGlI1z4xDCz8OMyXR3cWDLvAeeMlrSBE36zs0aWu1cIBwtIFQx/Rr34Qexnck7pRc
	 0Lv/7b35YiaZ5k06HQyUvF9fELil09i63XCzGiV6Sn4HCcJVUW9ZbWegpuCmQQrw3E
	 lLFyjmhTYzo5g==
Message-ID: <sashiko-outbox-263334@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/12] soundwire: mediatek: add MT8901 clock operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211092750.47819-9-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
 <20261211092750.47819-9-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 12:05:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] soundwire: mediatek: mt8901_sdw_derive_fs_mode() omits
  RATE_11025
- [Medium] soundwire: mediatek: teardown race in mtk_sdw_enable_irq()
  causes UAF
--

commit 2473009163b9657018858c222d5c4312778abdd4
Author: Trevor Wu <trevor.wu@mediatek.com>

soundwire: mediatek: add MT8901 clock operations

This commit adds the chip-specific clock operations framework for the
MediaTek SoundWire master driver along with the MT8901 implementation,
and wires top clock enable/disable into link initialization and teardown.

> diff --git a/drivers/soundwire/mediatek/mt8901-afe-clk.c b/drivers/soundw=
ire/mediatek/mt8901-afe-clk.c
> new file mode 100644
> index 0000000000000..1ca60780e0aa1
> --- /dev/null
> +++ b/drivers/soundwire/mediatek/mt8901-afe-clk.c

[ ... ]

> +static int mt8901_sdw_derive_fs_mode(struct mtk_sdw *mst, unsigned int r=
ate)
> +{
> +	int fs;
> +
> +	switch (rate) {

[ ... ]

> +	case RATE_12000:
> +		fs =3D MT8901_FS_12K;
> +		break;
> +	case RATE_8000:
> +		fs =3D MT8901_FS_8K;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}

[Severity: Medium]
Is RATE_11025 missing from this switch statement?

MT8901_FS_11D025K is defined in enum mt8901_afe_fs_mode and RATE_11025 is
defined in enum mtk_sdw_sample_rate, but 11025 Hz falls into the default
case and returns -EINVAL when an 11025 Hz PCM stream is configured.

[ ... ]

> diff --git a/drivers/soundwire/mediatek/mtk-sdw.c b/drivers/soundwire/med=
iatek/mtk-sdw.c
> index 90893fd916ccd..c233fa149bd84 100644
> --- a/drivers/soundwire/mediatek/mtk-sdw.c
> +++ b/drivers/soundwire/mediatek/mtk-sdw.c

[ ... ]

> @@ -135,6 +145,7 @@ static void mtk_sdw_link_deinit(struct mtk_sdw *mst, =
int idx)
> =20
>  	mtk_sdw_enable_irq(core, false);
>  	sdw_bus_master_delete(&core->bus);
> +	mtk_sdw_disable_top_clock(mst, idx);
>  }

[Severity: Medium]
Can mtk_sdw_slave_status_work() still run after sdw_bus_master_delete()
and mtk_sdw_disable_top_clock() during link teardown?

mtk_sdw_enable_irq(core, false) sets core->interrupt_enabled =3D false and
runs cancel_work_sync(&core->status_work) without synchronizing against an
in-flight mtk_sdw_core_irq(), and only clears MCP_INT_IRQ afterward:

CPU0                                CPU1
mtk_sdw_link_deinit()
  mtk_sdw_enable_irq(core, false)
                                    mtk_sdw_core_irq()
                                      if (core->interrupt_enabled) // true
    core->interrupt_enabled =3D false
    cancel_work_sync(&core->status_work)
                                      schedule_work(&core->status_work)
    core_updatel(..., MCP_INT_IRQ, 0)
  sdw_bus_master_delete(&core->bus)
  mtk_sdw_disable_top_clock(...)
                                    mtk_sdw_slave_status_work()
                                      mtk_sdw_update_slave_status()
                                        <-- use-after-free / unclocked MMIO

When status_work runs later, it accesses MMIO with the top clock disabled
and passes a deleted (or freed, after driver remove) core->bus to
sdw_handle_slave_status().

In addition, if status_work is already running when cancel_work_sync()
waits, its trailing mtk_sdw_enable_slave_irq(core, true) re-sets
MCP_INT_SLV_MASK after mtk_sdw_enable_irq() cleared it.  MCP_INTMASK is
also updated via unlocked read-modify-write in core_updatel() concurrently
from process, workqueue, and hardirq contexts, so mask updates can be
lost.

Clearing MCP_INT_IRQ and synchronizing with the IRQ handler (and serializing
MCP_INTMASK and interrupt_enabled with an irqsave spinlock) before
cancel_work_sync() would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092750.4781=
9-1-trevor.wu@mediatek.com?part=3D8
