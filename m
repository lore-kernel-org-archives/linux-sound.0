Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798021607;
	b=pmxhC4/OxVsA7YiwbMXURQLzcMXB568OmKF0RSAA/v0i8aWvX420vpWZ3UG7QVm+e59e
	 kytNivY+EcMzZ6upu/0nRPSsaj2sxi+zQtC8S0bmiztwE291MteDHX75K/e0XYCc0bJtb
	 CCUyshJw5ZN1UO7I+lU8C6YKbtePaDjjomUcGyg/0pmMJecH6Q9MFs+aGrR3j4V1fIoRz
	 ZI70EK65K1Z0siNRhw3BMpcSW/r03yagJxrqH/cmm9F4GAots8qzhUs6mgXfOmTjB+PLO
	 tnYoCFpN6ac2bLNQ9qWX75KC/4PMR6pHSn9WEniVZgWoWT1QxSoyQPsIwzE00CrQS5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vFZAYXJ9JLGH90FtvE2pG0x76aB5PcYminFsbUqurNQ=;
	b=vdKPUFpF/k5+969Hb4h9i3Woukeh+DGKNslFIJj2vNwU1MDZufYs46qbFipg2/YDeefI
	 OY184JQh4jHP4k7acNMR7bWKkhdnDO6wzcXsXFLGpw5bAZ4djUdWQL0kxShDO74TQ4v6P
	 ERWKJZyFxc4TxOP5tzSLzH6HknaifgcfBoEwdA5GCqVIHZMfIeVfpVeAk07EROrYJMgLB
	 IpwtH7jxyaatMAOInRm0ENAsr418Vzvwl34dypSIBqD4qgLRE7IgPABJS+vEIpdv6wAiz
	 gxfbaJCnky8nLzOPlQKYe9marlcUhWsWqvIuqBzYNFw5/qKcPERvwnvY+w8/6yzyTbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7EFa5IT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3AE606A333
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 10:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C3AE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7EFa5IT
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-681efff34e1so1568433d50.3
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 02:26:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798021606; cv=none;
        d=google.com; s=arc-20260327;
        b=Eds8WznpJcfXT+mZC+4bqN7tiK6/llmswZNJGze4xSUNsZaRnMeTShWDPWydkTAgZG
         YxnGqwToK4hdIZ/kb0RfQL+wLsMyLgMnE6uQ2LkKCxE2R/FVTEWeLdxzztW3c8OxYE38
         5IZNyxljaEEu3/GPVGCth6hQUwXHXBkDknGx5GbrrgVOaGncTvniFUvzQxBobcVEp0d9
         gwYy3niXuJ4NKEzGYTILwm/HTYsiFARZ6wzQ/fj1MC6mc9zaFh1oJJiV5l7rOpLcC5Zv
         Ok3tQS7fKhSybQB65jTTFzErkYqD6xDY/X678kQExklj6/Fm0eYlmNO/SVOFixPsLtJP
         3xsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vFZAYXJ9JLGH90FtvE2pG0x76aB5PcYminFsbUqurNQ=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=lX81bRsLCqf7DrO9n0j0JPmWUEaM1Lkn1RpVmM6Uj8Y1DO0lM09GODwnGDDkufEmfI
         jpE+Ujo22kow5IEytCNO/mqCRUigZIspSc0kjoHJGkg8JQ3XQXqCFJapWQVbSvHoSFV0
         P3PUxvAZy1mi/s9KdWbanr44Lv9f5a7wkbpqQ6GXv5yf+ltStL7FmCPG3nDfeKo/nZmG
         8zFF9seaN8VOL9JvqdeAscGUAJot0RnkcE/S0FVjK9ay37LYFCqTshEsVOUbSAQAVOlU
         vJmI6+N0BiS7EtnVr6tqOPll5KiobKe5zdBCP1j+wdzAwW9T+BdL9h78+q5Wgvi0DCoy
         S33g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021606; x=1798626406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vFZAYXJ9JLGH90FtvE2pG0x76aB5PcYminFsbUqurNQ=;
        b=O7EFa5ITJxTSyneEzog3blPUCDeNLF9MFb8+sK3nFaZo6J1uZHTHAdsWVM4+7ETVMu
         8xCT1nRxh3i/TTBbJn3d+ktvZBdlKINpX3nKJvKERWmFYQ82xPlXPOLKvCVS/igtuTjc
         GlZ6rIRwaz9X2yxYrLvgIecdpfTQZLtY/3VviBVfp5QY5gOnnuSFdjRnsFmyQc3dkhPQ
         9gDa/7MnqK15jb5YQ0OHYhwd0d5gph3cf/2H5lrs05r3WJhGQDv5nZMBcQtNMwrcGHjI
         pDaYahCvpm3t1dTIa6ghIIq4F8YmzDiQSBPtB0nxdmGgAcLMoITXWt+gKi9xoeGPm93U
         852Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021606; x=1798626406;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vFZAYXJ9JLGH90FtvE2pG0x76aB5PcYminFsbUqurNQ=;
        b=WQe3085dyOFiqN3rSDEkVViaPCqxHM9+nAv3P+f+DvvpvgiKmEoT/OytuRe6MIM2GI
         XkBPLDVJmGSKtmwcWWy1EfnqVrs5tCwPvxT3EwXXD4iFiEirzTyxEbBsQ8KxnYC3UPHC
         KQ/MHKhXzdtL+0hlvC1I0jsZeMll+i4rwME3SVFeIgRF4WiviCSi85/O7dQN++w857k1
         SRM2mU1APqVMviy+Us43Bv5j6N/wtj5SKxFqPSE+lxo4BsrTYkDFu5hO4vW6FtjIPNYE
         CtAo1WyQbz0+8g+45QHSrRK1euCkmviqsgud1wkyw0duVs9Y2LNXlq+WnZs1U7K5ths0
         JuiA==
X-Gm-Message-State: AB4q+uHPkZT0G+xFKRyMq1NIFytPN6q7naLT9BEt8TZp2/dHB26tD2Pe
	N8mmw/4NMhIMfJYKYndUpxBT11Nz/t26RX1UXvf0RgtKa1pWfEWUa6TLORZJjELWaUq4OwUU0LW
	WqxZCxI2MVHoseMLD9t6Hv6sMm9CNcpcr20i+zPI=
X-Gm-Gg: AZFdTZeYRch527qa+MEDnYCr9OeZVDejZD9uQH+DFQBPB8PIs1gYKkHEmN55gAne+h4
	Z6FdC/TIeIUXjjyKQC8re7JCWHaapd83UUB85f8WViWnyUAOwMLRtGYJEv7amWaSqCXdxlMJXrW
	027qbljWGvua8po3sgzCvHMhAGwJjRbzv+vyfDGaZmJrKSIkY6hQm7Z2RxGkINh4XlIJaTCG5n9
	5EJPleO17gIpwmYlWhbY7nx06a6q+VKeJKWhINqIg7w/b1awzkKf78e2IhWOX0zVISSqoiEW42N
	HPHZ/e/UbLwEh7NZ3zunofGsoI2sYdpT0JJc1uFTjqJ2qUK995V4bnurX6I4NbyqMIzuRb6peRS
	EZAUPigFSCoobWHOVwq+m946rHlY1YKjs6D7ovIopbkybhAnDGjp3CFgLLAX8a2nWarDU4tZITM
	BGbMyHzZi78nwUDm8XJcPPCNv2lq0Ut/Y9Z1iA77E=
X-Received: by 2002:a05:690e:408c:b0:682:27f4:a806 with SMTP id
 956f58d0204a3-68227f4b01bmr86604d50.33.1798021606373; Wed, 23 Dec 2026
 02:26:46 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223092938.134632-1-gunther.muller2008@gmail.com> <sashiko-outbox-285876@kernel.org>
In-Reply-To: <sashiko-outbox-285876@kernel.org>
From: Gunther Muller <gunther.muller2008@gmail.com>
Date: Wed, 23 Dec 2026 12:26:35 +0200
X-Gm-Features: Aa3M54o0AHP8vBS2y_5gJQOsXYNqb33efcG7MeZvqM_kmsBvLXKD5c6eVCDBFMw
Message-ID: <CAGtMPRGm70pbfm5UFT8mjfQicy0rZhgiXBM6L7VDQZ-sOtqZUA@mail.gmail.com>
Subject: Re: [PATCH] slimbus: messaging: validate response length before copying
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 23 Dec 2026 at 11:43, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] slimbus: msg->num_bytes check conflates TX length with RX
>   buffer size in NGD
> - [Low] slimbus: data race on msg->num_bytes between NGD setup and
>   slim_msg_response()
> - [Low] slimbus: unratelimited dev_err() in slim_msg_response() RX
>   callback path
> --
>
> commit 44d45b406e34b25636f357a1b0f80419c31ee706
> Author: G=C3=BCnther Muller <gunther.muller2008@gmail.com>
>
> slimbus: messaging: validate response length before copying
>
> This commit adds a length check in slim_msg_response() to reject replies
> whose length exceeds msg->num_bytes before copying them into msg->rbuf.
>
> > diff --git a/drivers/slimbus/messaging.c b/drivers/slimbus/messaging.c
> > index 28a029623059c..cc9eef7a4dbfd 100644
> > --- a/drivers/slimbus/messaging.c
> > +++ b/drivers/slimbus/messaging.c
> > @@ -42,6 +42,14 @@ void slim_msg_response(struct slim_controller *ctrl,=
 u8 *reply, u8 tid, u8 len)
> >               return;
> >       }
> >
> > +     if (len > msg->num_bytes) {
>
> [Severity: Medium]
> Can this reject valid replies from the Qualcomm NGD controller?
>
> In drivers/slimbus/qcom-ngd-ctrl.c, qcom_slim_ngd_xfer_msg() uses
> txn->msg->num_bytes as the outgoing TX payload length copied from
> txn->msg->wbuf, while callers allocate a larger RX buffer (such as a
> 40-byte rbuf in qcom_slim_ngd_enable_stream() with num_bytes set to 2 for
> SLIM_USR_MC_RECONFIG_NOW).  qcom_slim_ngd_rx() delivers the resulting
> SLIM_USR_MC_GENERIC_ACK and SLIM_USR_MC_ADDR_REPLY messages through
> slim_msg_response().
>
> Because callers cannot increase num_bytes to match sizeof(rbuf) without
> corrupting the TX payload, any valid firmware reply longer than the TX
> request will be dropped and cause stream setup or address queries to time
> out with -ETIMEDOUT.

qcom_slim_ngd_rx() strips the 4-byte header/TID (len - 4) before calling
slim_msg_response(), leaving 1 byte of payload for GENERIC_ACK (<=3D 2)
and 7 bytes for ADDR_REPLY (<=3D 7), so no valid Qualcomm NGD replies
exceed msg->num_bytes.

>
> [Severity: Low]
> Does reading msg->num_bytes here race with unlocked updates in
> qcom-ngd-ctrl.c?
>
> qcom_slim_ngd_enable_stream(), qcom_slim_ngd_disable_stream(), and
> qcom_slim_ngd_xfer_msg() publish txn into ctrl->tid_idr via
> slim_alloc_txn_tid() and then update txn->msg->num_bytes without holding
> ctrl->txn_lock:
>
> CPU0                              CPU1
> qcom_slim_ngd_enable_stream()
>   slim_alloc_txn_tid(ctrl, &txn)
>                                   qcom_slim_ngd_rx_msgq_cb()
>                                     slim_msg_response()
>                                       spin_lock_irqsave(&ctrl->txn_lock)
>   wbuf[txn.msg->num_bytes++] =3D ...
>                                       if (len > msg->num_bytes)
>                                         <-- data race
>
> If a delayed or spurious RX response arrives for that TID before the TX
> setup finishes, slim_msg_response() can read a stale num_bytes value and
> trigger a KCSAN data race.  Finalizing num_bytes before calling
> slim_alloc_txn_tid() (or updating it under ctrl->txn_lock) would avoid
> this.
>
> > +             spin_unlock_irqrestore(&ctrl->txn_lock, flags);
> > +             dev_err(ctrl->dev,
> > +                     "Got response with invalid length:%d for TID:%d\n=
",
> > +                     len, tid);
> > +             return;
> > +     }
>
> [Severity: Low]
> Should this use dev_err_ratelimited()?
>
> slim_msg_response() runs from the RX DMA completion callback
> (qcom_slim_ngd_rx_msgq_cb() -> qcom_slim_ngd_rx()), and this path leaves
> the TID in ctrl->tid_idr until the transaction times out.  Repeated
> oversized replies for that TID can flood the kernel log while the
> transaction is pending.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223092938.13=
4632-1-gunther.muller2008@gmail.com?part=3D1
