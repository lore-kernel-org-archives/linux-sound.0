Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817047;
	b=zKjiYFPvDzTnbvockKzVHl/55UORXtRHW9wTVYejXvHYq21SMh7G4dDgvGnfus96cv/F
	 OB+a0OntLDcm5YpubO7iJWDAzWnZLTBZpdttNU4NFZqIcjqyWNXyK7XhGnhbIoyyd5MgX
	 OVz4/AqCzBwc/UkKpP1K4u34W5YupSDUftvGGkamfPXsXAGPVYL+I4jWpTPr0N/um9ggZ
	 x+lDIzivUgEB6JHGV4GWilk8H73J+4WgYi0LSbStZhZisB2wVsWHqhpp6IEUjMVsEgud2
	 9hdG6i1lkqk1kG8s5eJR62UbD2c5RtWwWKx+20ejhGvDln28LvL6PkASAWLQdj/qHkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817047;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GMLtNMAU9GlcYecAhSzcGtvcWmutnCPv9tYrYiblab4=;
	b=BWzbQIKcDZ98KzpkPeCRN5PT46o8xCty7UD5coVTki+Vltng9xvL/AS025aghblNL8vc
	 0Pys95ZGymfQiSvwElEOdv7/DH0t30F+ritW1n+wUY3wmSI8QoGiq8xMdkXaxPqaQiead
	 FvN9oFlTUNrYSl3FIlGI0dTOz5t1Gs35mjgWn6zDaQ9j1QIMgsuhVj1KQQqeaxSjgT5ER
	 bY4V0vM7hNV5aTnV9RpVc2HVJoVqigfmNqtNaW/wTQ7uIvmLdSugYsdBhqKcpOtIXNPEF
	 BzZMGx/PkG9VcVnoHCRu0JhR0eGPREafnT5tQjY6r1nIzCBBWK5AuV6Ke2l3jtWA3hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVkI2qDF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C238E606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 01:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVkI2qDF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52D371F000D9;
	Mon, 21 Dec 2026 01:37:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797817047;
	bh=GMLtNMAU9GlcYecAhSzcGtvcWmutnCPv9tYrYiblab4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oVkI2qDFUjBcJTfhISeaaBkQqfvg0OzSSKSWBzEDH4PYwCxQAjuvrA5+fmm7HrYv/
	 5TE7Z8zH97c2G+xjKZgApZ8muJnhn6ZRdmcIcbqan38h8i46huK52VGhExhUaZCTR9
	 slL6L0YTZh+Ik3Lig1rnqp5mqf0Qc0c73YB9nx178QFrxdSqpoZn63F5oC7fFvQ3Uj
	 L3C5YJThCoZ0sK1Rfx9YIQ758oNQxTov7SONSL+1wRByXwsgEOXay23CQbZc9ewZ2B
	 0lahsVEmiaa0lD/1ekZjR3UPAvZ5HEyLbpn8vR914ED9Y5WgYbGRrDB14X3y2XTfjO
	 ak3a1xzN4qd8A==
Message-ID: <sashiko-outbox-280833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] slimbus: qcom-ngd-ctrl: Serialize SSR/PDR down with
 runtime PM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Gao" <gyf161023@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261221012340.24138-5-gyf161023@gmail.com>
References: <20261221012340.24138-1-gyf161023@gmail.com>
 <20261221012340.24138-5-gyf161023@gmail.com>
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
Date: Mon, 21 Dec 2026 01:37:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] slimbus: qcom_slim_ngd_down() still races with
  qcom_slim_ngd_runtime_resume()
--

commit 717e6bd9a55cbe6b5950363cde6a76d4e314fee1
Author: Yifei Gao <gyf161023@gmail.com>

slimbus: qcom-ngd-ctrl: Serialize SSR/PDR down with runtime PM

This commit moves the QCOM_SLIM_NGD_CTRL_DOWN state check, state transition,
pm_runtime_get_noresume(), and qcom_slim_ngd_exit_dma() under
ctrl->ssr_lock in qcom_slim_ngd_down(), and adds pm_runtime_barrier()
before marking the controller down.

> diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-c=
trl.c
> index e34db60d474e7..317473c1a5feb 100644
> --- a/drivers/slimbus/qcom-ngd-ctrl.c
> +++ b/drivers/slimbus/qcom-ngd-ctrl.c
> @@ -1528,9 +1528,18 @@ MODULE_DEVICE_TABLE(of, qcom_slim_ngd_dt_match);
>  static void qcom_slim_ngd_down(struct qcom_slim_ngd_ctrl *ctrl)
>  {
>  	mutex_lock(&ctrl->ssr_lock);
> +	if (ctrl->state =3D=3D QCOM_SLIM_NGD_CTRL_DOWN)
> +		goto out;
> +
> +	pm_runtime_get_noresume(ctrl->ctrl.dev);
> +	/* Wait for runtime PM callbacks running through the PM core */
> +	pm_runtime_barrier(ctrl->ctrl.dev);
> +	ctrl->state =3D QCOM_SLIM_NGD_CTRL_DOWN;
>  	device_for_each_child(ctrl->ctrl.dev, NULL,
>  			      qcom_slim_ngd_update_device_status);
>  	qcom_slim_ngd_enable(ctrl, false);
> +	qcom_slim_ngd_exit_dma(ctrl);
> +out:
>  	mutex_unlock(&ctrl->ssr_lock);
>  }

[Severity: High]
Can qcom_slim_ngd_runtime_resume() still run concurrently with
qcom_slim_ngd_down() when ctrl->ctrl.dev is already runtime-suspended?

pm_runtime_get_noresume() only increments usage_count to block future
suspends, and pm_runtime_barrier() only waits for in-flight callbacks.
If ctrl->ctrl.dev is already autosuspended, pm_runtime_barrier() returns
with runtime_status still RPM_SUSPENDED and runtime PM enabled.

A concurrent SLIMbus transfer in slim_do_transfer() can then call
pm_runtime_get_sync(ctrl->ctrl.dev) and enter
qcom_slim_ngd_runtime_resume() without holding ctrl->ssr_lock:

CPU0                              CPU1
qcom_slim_ngd_down()
  pm_runtime_get_noresume(...)
  pm_runtime_barrier(...)
  /* still RPM_SUSPENDED */
                                  slim_do_transfer()
                                    pm_runtime_get_sync(...)
                                      qcom_slim_ngd_runtime_resume()
                                        qcom_slim_ngd_power_up()
  ctrl->state =3D QCOM_SLIM_NGD_CTRL_DOWN
  qcom_slim_ngd_enable(..., false)
    qcom_slim_qmi_exit()
      qmi_handle_release(...)
      devm_kfree(..., qmi.handle)
                                          qcom_slim_qmi_power_request()
                                            <-- use-after-free

The same race also lets qcom_slim_ngd_init_dma() run concurrently with
qcom_slim_ngd_exit_dma(), or lets qcom_slim_ngd_runtime_resume() overwrite
ctrl->state back to QCOM_SLIM_NGD_CTRL_AWAKE so a second SSR/PDR down
notification repeats the teardown and double-frees ctrl->id.

Even if qcom_slim_ngd_runtime_resume() runs after ctrl->state is set to
QCOM_SLIM_NGD_CTRL_DOWN or ctrl->qmi.handle is cleared, it still returns 0,
allowing pm_runtime_get_sync() to succeed and qcom_slim_ngd_xfer_msg() to
fault on a NULL ctrl->tx_base when ctrl->tx_tail is non-zero.

Disabling runtime PM before tearing down the controller (and re-enabling it
on bring-up) would prevent new rpm_resume() calls from entering
qcom_slim_ngd_runtime_resume() while the controller is down.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221012340.2413=
8-1-gyf161023@gmail.com?part=3D4
