Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829947;
	b=a7ya7tj9OzsduFtEG4YNW0CqwGmApv8HsXkRD1NceLVn3rUm901NgbOdWfOJRuHKqyLh
	 L4oPu4uKOoMlPJE4fZNqq7OlRfOqQ5nsMV35CIQiw6NvrOM3YE7gLviiojndQHYnbq6oS
	 2Qo+84O2MCREfENHI8k8rHd/t2mpp5DvwVKCFXNoyNVVwRFMBa/3ehQmtEMUKPoQh1sEc
	 p5iGmTcDeRKMu5LCWs0pf7QBH6TqSOje2oMXDfBDVPkYdL9vjjFxtmY6zoOhet42hCkLN
	 kvcPlW4xn99QUIV3haYWKt3rlO+CM4+mB851Q0iFt1qihwUOpTUt0lR4cNYNj3kFkNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829947;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oQE4/F0oCJ/zGHwsNo7hXI2OBp44QI+DXtsO1AoMz68=;
	b=5tR6ofw0T91OHANH8HsbRud8uxP3dSmhvVYYDMZ0S52/UaP4n1lyZvNQWLW4J8BwPMdT
	 jUDIxh9+bBIdKuEyWJ9Epdwv42aRSx9jdADMC6iYR6lToif5M8o33TqqjqXT0vFNG7sTK
	 WowtiFeO92nYf/Ao+7HOxqpJ500gfV04BEkRdtXU3MwpJ9kvRUyqhaSyGnG+ditXPf+SK
	 Ze0Cvp4NbSKIOuldHRBzquSauhjThEIMbav6bT+F1eeFbeNGG5MX5LC7aECYyn8hTAnDN
	 s6CedVqnr3Dws3rKHJq2/aGlbyCpXO5fQ2ydwWhNEtRVLlqc/RMsgimdvx+GD0nGTLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j7BO/k6C";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1051E606A31F;
	Fri,  1 Jan 2027 18:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7BO/k6C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D1001F000C4;
	Fri,  1 Jan 2027 18:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798829946;
	bh=oQE4/F0oCJ/zGHwsNo7hXI2OBp44QI+DXtsO1AoMz68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j7BO/k6CNE+4s6RaJWm4YDBjM1cVIly2VWBymJyxb06q2JiOu4svR6Vnvue0IY0Rg
	 R13jICQgTWiw0uLROZ/lwdnvtMiUBd21Lqg9PZdMeA644SAZFm/XFojgF/+Hy35SRc
	 6qZjHQCuJ4yYGOrnNWto3cAp9JXtUuptmIkbxqm4Z+2hQUdnuyEuX/zuKrxRc6XkL/
	 OTafjbtQw7XhyXzjX6PikiO4BacWs5PFxjyG97kFiU/4a/9HgvSjqnUMMGCYMgiM5p
	 /WCIQbXSbJAWhN5QS2PEZzZAcURlf4FbTSexhNjUC7toMdrtBaqfotIgGVR/wTGAZl
	 ld+gMRafEMNZQ==
Message-ID: <sashiko-outbox-294944@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] soundwire: qcom: quiesce controller IRQs before bus
 deletion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nicola Nicodemo" <nicola084@gmail.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20270101184239.41819-2-nicola084@gmail.com>
References: <20270101184239.41819-1-nicola084@gmail.com>
 <20270101184239.41819-2-nicola084@gmail.com>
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
Date: Fri, 01 Jan 2027 18:59:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] soundwire: qcom: irqd_irq_disabled() guard skips wake_irq
  sync on teardown
- [Medium] soundwire: qcom: disabling ctrl IRQ early starves broadcast
  completions
--

commit 5e81b9d3b411b9180e724bf34ae3fe46e2ff01c9
Author: Nicola Nicodemo <nicola084@gmail.com>

soundwire: qcom: quiesce controller IRQs before bus deletion

This commit disables ctrl->irq and ctrl->wake_irq before calling
sdw_bus_master_delete() in qcom_swrm_remove() and in the err_master_add
error path of qcom_swrm_probe().

> diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
> index e48baf0883f12..4ff7004048ed7 100644
> --- a/drivers/soundwire/qcom.c
> +++ b/drivers/soundwire/qcom.c
> @@ -2130,6 +2130,11 @@ static int qcom_swrm_probe(struct platform_device =
*pdev)
>  	return 0;
> =20
>  err_master_add:
> +	if (!irqd_irq_disabled(irq_get_irq_data(ctrl->irq)))
> +		disable_irq(ctrl->irq);
> +	if (ctrl->wake_irq > 0 &&
> +	    !irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
> +		disable_irq(ctrl->wake_irq);
>  	sdw_bus_master_delete(&ctrl->bus);
>  err_clk:
>  	/* tear down cross-link + mask peer IRQs before devres frees us */

[Severity: Medium]
Can the !irqd_irq_disabled() guard skip synchronizing an in-flight
qcom_swrm_wake_irq_handler() thread during teardown?

Both qcom_swrm_wake_irq_handler() and swrm_runtime_resume() call
disable_irq_nosync(ctrl->wake_irq), setting IRQD_IRQ_DISABLED without
waiting for the handler thread to exit.  The new guard in err_master_add
and qcom_swrm_remove() then skips disable_irq() and synchronize_irq():

CPU0                              CPU1
----                              ----
                                  qcom_swrm_wake_irq_handler()
                                    disable_irq_nosync(wake_irq)
qcom_swrm_remove()
  pm_runtime_get_sync()
  !irqd_irq_disabled(wake_irq)
    /* false: skips disable_irq */
  sdw_bus_master_delete()
  pm_runtime_disable()            pm_runtime_mark_last_busy()  <-- race
                                  pm_runtime_put_autosuspend()

This leaves qcom_swrm_wake_irq_handler() running runtime PM operations on
ctrl->dev while teardown disables runtime PM and clocks.  Reading
irqd_irq_disabled(irq_get_irq_data(...)) also inspects internal IRQ state
without desc->lock.

Calling devm_free_irq() or running disable_irq() and synchronize_irq()
unconditionally via a helper would quiesce both IRQs regardless of prior
disable_irq_nosync() calls.

> @@ -2160,6 +2165,11 @@ static void qcom_swrm_remove(struct platform_devic=
e *pdev)
>  	}
> =20
>  	pm_runtime_get_sync(&pdev->dev);
> +	if (!irqd_irq_disabled(irq_get_irq_data(ctrl->irq)))
> +		disable_irq(ctrl->irq);
> +	if (ctrl->wake_irq > 0 &&
> +	    !irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
> +		disable_irq(ctrl->wake_irq);
>  	/* delete bus before dropping peer_ctrl; in-flight ops deref it */
>  	sdw_bus_master_delete(&ctrl->bus);

[Severity: Medium]
Does disabling ctrl->irq before sdw_bus_master_delete() starve
ctrl->broadcast completions when a PCM stream is open?

ASoC binds the card to qcom_swrm_dai_component via a stateless device
link, so the card is still bound when qcom_swrm_remove() runs.
Unregistering codec slaves inside sdw_bus_master_delete() triggers
snd_card_disconnect_sync(), whose PCM release runs qcom_snd_sdw_hw_free()
-> sdw_disable_stream() and sdw_deprepare_stream().

On non-QCOM_SWRM_MM_PRIMARY controllers, those SDW_BROADCAST_DEV_NUM
bank-switch writes wait on ctrl->broadcast in qcom_swrm_cmd_fifo_wr_cmd().
Because qcom_swrm_irq_handler() is the only producer of ctrl->broadcast,
each write times out for 100 ms and returns SDW_CMD_IGNORED (-ENODATA).

Unregistering the ASoC component before disabling ctrl->irq and deleting
the bus would avoid this starvation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101184239.4181=
9-1-nicola084@gmail.com?part=3D1
