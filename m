Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796511116;
	b=RxFkE+DUrf1oQyKXPCUhE9qIQekj3RqFxvfPtaW6RocsiTkSe1l7D4jRyWL5kOkw/25c
	 oygG3umWpY4AJ5YIrVr9IcEpUG0v6HF9TA/Jdg3+JUItoodhKw8pHu3m4hu6fxouU2ev3
	 kP7pbic5bi90J7rfG9TGsv9AAIZHY+2lrtFchgvbdmSNbSFTFI4Emtpvn0ZZJbmitUK4e
	 t/9C2H5fGzWASp/3SmAEiD8uwyhm1N/F8zr5pvz0FdA3Xt9/QwCmzJZFK+pPSaaTQ1jyh
	 C2nsAW07ZavqIKyhX/vVTMjv8KNQH3CQgqFIGFvGhffdgMIwfRnWhpkXdxJ8ZYfWBUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rAID7jQxcLAVcbMhi1WtJ+vFz5PjbLIYNsOK/sqMvto=;
	b=GwHuN18v7IhtPXScn+zr8QmgzPxAsyhmDMMYdKsbks73AiDso5EJAwSmzGF5wXpuoR3T
	 AxpwP4AIJplxejVEtPeyr9n8U/Fo6plHs+uqSWbRp4DD3veK4uKRGZx3rHcbAXLJE2reE
	 3ya68o5hMxwdtCaxaxnm2x0EhUHZ8HDmpx1U+dDvv7+PuuCOMkv5J+acsJ0EF4yp6zr3V
	 xg7CTJELurJuECdcKhMPAWmJiXXW/wUnDRxjLVC5rVJ7cD0Yc6TMcWEnlu6TDzIhfl5hH
	 BiYJjI6Uxj837byI2nsqEypvwa9A66yWkHlykNhH+1IRS3zZprJA2J0RaBAOz5FVctA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owFPScKm;
	arc=fail smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B452F606A322
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 22:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B452F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owFPScKm
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c50aaad19fbso261833366b.0
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 14:51:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796511114; cv=none;
        d=google.com; s=arc-20260327;
        b=sCTt+Obdg/PzOIZ8YWtJVg9s3XaOVthNd4PxDEuEy24lsE6ryQkHJFyLYYuP1jSqZl
         KeyM+mX/9YlxT8Labr9qja8WHF4FVQH7zoT+vOP3Ao3WcmdPlIjRbQs/9F7vNcw0vjab
         mn40SmKiCsVFKCNwb4qrLl8NDWiaKmwZV13XszA4XrmBVmgTn42eHc05UR+5QSJZU0i5
         GLb2PYZb/q0uMSpOpmvZDqon2BtRSRt/2pJKOak/afikydvTO8QCsjbmNR1i4KOn4EPF
         MlYIIRkM8FoFwdU28L5XQpwE0kGXS2ncdz5Trk1CbDoCXJfEAJ3jRDS1zNtxZ5iZM3WM
         +0VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rAID7jQxcLAVcbMhi1WtJ+vFz5PjbLIYNsOK/sqMvto=;
        fh=NeJqU8mWVNuBW56CL2bdOVXFX3zd0MTJDq08jWzFgxE=;
        b=Np5ZyYcHEaOvMHtjWN5J64Nv1RJxc8HV+hKJsjVmwm3lg5H6EeCyVnCqlToF7BXgfU
         ACk8eajMhLnVliRxxP7tbJVfvZRKeAATFUhV3m3fOcyKtcZzOzWCaANNqUuwSAsPU/Zd
         gUvQvPdZJu0tqMQkGwa5/oe0DgkSPsHGVwaOw7wAdxbkcPbzVbBAut9GYVHGb04SLKqx
         RzUmVCSsV0/vGh/skU2GGsuSUK0zjk4fU3nqqKGXrgzsQUnJzlufwzc7QMOwsXw4IlAS
         ysmClnHxj2ScgX8LRgwnZGNtp0KoEC2Wqu85f5yI2BhU0/Mu47KzU9TG51qZ9lwjEtZK
         n4Mg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796511114; x=1797115914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rAID7jQxcLAVcbMhi1WtJ+vFz5PjbLIYNsOK/sqMvto=;
        b=owFPScKmLHNMBLahxviDP+7NcDhk9UMoljT9+WamitMKICub/A7MF0G6EXyE2F+cQy
         FRomgMaMuUUlvxvEKUz/l1+BU5YbhzhEcCB13Z5pDquWWLsrlcKr1WBoXkPlI5Zjs24R
         As9JNxGhz5MNuFlqhTtQqTGAZMJW1Aave7YtZT9lzQeVS1AsnntmC7o81fjYPJS/Lrry
         XYS785+RK4KZMXmDGNi0/UYBm78lyVcpuqo0vkogIHgWQK4btfcsD71sFua6Gz76sCtN
         scRR2jWIdT8JewTYiqW9DUqXcMEHQZQOfpeGSZRTbVI5+vOxOwrTdmy3v6A7bPJqPGep
         ditA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796511114; x=1797115914;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rAID7jQxcLAVcbMhi1WtJ+vFz5PjbLIYNsOK/sqMvto=;
        b=PlLJ0T8Yq7LDF51eZCtDO8zs/SpbMnBMwkT6pI3llNUuO3kbzWBeLYZUV001WqJxJv
         xmumi+6mrLktl/VrShLLpu3zYNmFAttQcA8vzr5v9OQUPK635dxORraPUu9D/RcZnJAL
         EPnCd9A6PybgiIxtqObRD6mwo5h0bPtNCHwJF7N9N3FtYKkW4ySvFbnRtAarr7PagE2/
         3x0KohcWqKJNdgZxUrhfGBPYHm2Joiqn241x7Hb9j+ZlLG0PPMMeYCDsTAaoxMv74XzF
         6dQRRLWFxXCvQkCK1UQPhQltfc0szivL/fvK98p+68VNbsC4B9ipNqN8CSJimAy7akhP
         cnjw==
X-Forwarded-Encrypted: i=1; AL+hErFf9pn/qcJUm+rkGQveVFkKNK5Oj937LQam34IuCXBxhJFy2q/z8/gH4NyLCRsutXxhzQAQ3A04f3EoNQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/eYcme/UXz916y9f079Peh0/8893qNAmJo0AFzvn2/w/Y5xhNj
	xoMZI13Ic5K/Nd8J9B0NUr4TXxzN3Omg4A379y968JoqF4JhVO3TU3HVMwXTJ/l4gfHjPm30WRt
	9vB/RSp/oL9c6BEB5YxpXrsMNNoVkEQo=
X-Gm-Gg: AZFdTZeXsqsfftEqe+B64nueNJ2vm6jqxbekoFyRUbj9z/iKVEDdF/3Bk/kajmD6bUi
	Eeeb3NXGsAopbyYvSoRxMwYILpeBakOdYxogScGf79VGoY65Qo6gnFxidZL+pt9czKafS+UbYVt
	6qTli4SM+bSieX0s1/2+AoXM3AWqzS9XBCSIYjVROzbXET4YCAt2UV5u8bPDbn/2LGEyVD0iQAc
	omsIiXLd6ysbd8laq9fRnmuXq3PQzA3A+HEJCU3Hb86+9uxNSmyk9EIuAlbY3S6kwTLy33vWti5
	SyMrQbA+q6T4qZl/fAttF49rtz1gKVWzmuKwVlpMOOGiFgu0AcH8jTUIDsyx3Zb9OGAhFT6rU93
	KZFQVlASn3Mfqf0mr1dzqd9KkCXaqupnhuFfQ
X-Received: by 2002:a17:907:3e1a:b0:c52:4aa5:4fc6 with SMTP id
 a640c23a62f3a-c5261ecacb5mr372721066b.7.1796511113772; Sat, 05 Dec 2026
 14:51:53 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204133429.247377-1-yamane07ynct@gmail.com>
 <sashiko-outbox-249903@kernel.org> <CAHZ3=rqmYyCu7uT3dxiE2jKZHUrebL6h6Qni=Lchzn-Rp50cOg@mail.gmail.com>
 <871p7xt4ed.wl-tiwai@suse.de>
In-Reply-To: <871p7xt4ed.wl-tiwai@suse.de>
From: Daisuke Yamane <yamane07ynct@gmail.com>
Date: Sun, 6 Dec 2026 07:51:17 +0900
X-Gm-Features: Aa3M54p1EsXZbX6hl6_Be5nPQ6tI3Ft3p4sytsXMl07MikKlhx8hYgLJ2vLD-Rc
Message-ID: <CAHZ3=rrvk+5vsU8S_gaNGF=Ox-wWNBhi-RybLv-0VTJQtBUucQ@mail.gmail.com>
Subject: Re: [PATCH] ALSA: usb-audio: Skip packet header in Yamaha ZG02
 capture stream
To: Takashi Iwai <tiwai@suse.de>
Cc: sashiko-reviews@lists.linux.dev, linux-sound@vger.kernel.org, 
	Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=E5=B9=B412=E6=9C=885=E6=97=A5(=E5=9C=9F) 21:42 Takashi Iwai <tiwai@sus=
e.de>:
>
> On Fri, 04 Dec 2026 15:04:31 +0100,
> Daisuke Yamane wrote:
> >
> > 2026=E5=B9=B412=E6=9C=884=E6=97=A5(=E9=87=91) 22:52 <sashiko-bot@kernel=
.org>:
> > >
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue to consider:
> > > - [Medium] ALSA: usb-audio: OOB read in retire_capture_urb() with
> > >   pkt_offset_adj
> > > --
> > >
> > > commit 4f42e1ac4fec821d619625b40ff2e9b8d0f517f2
> > > Author: Daisuke Yamane <yamane07ynct@gmail.com>
> > >
> > > ALSA: usb-audio: Skip packet header in Yamaha ZG02 capture stream
> > >
> > > This commit adds snd_usb_set_pkt_offset_quirk() and calls it on every
> > > snd_usb_pcm_prepare() to set subs->pkt_offset_adj =3D 8 for Yamaha ZG=
02
> > > capture streams, skipping the 8-byte header at the start of each
> > > isochronous packet.
> > >
> > > > diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
> > > > index 0694c02558fea..ab149b22778fb 100644
> > > > --- a/sound/usb/quirks.c
> > > > +++ b/sound/usb/quirks.c
> > > > @@ -2138,6 +2138,23 @@ void snd_usb_set_format_quirk(struct snd_usb=
_substream *subs,
> > > >       }
> > > >  }
> > > >
> > > > +/*
> > > > + * Called on every prepare. snd_usb_set_format_quirk() runs only w=
hen the
> > > > + * data endpoint is newly prepared, which is not the case for a ca=
pture
> > > > + * endpoint that a running playback stream already prepared as its
> > > > + * implicit feedback source.
> > > > + */
> > > > +void snd_usb_set_pkt_offset_quirk(struct snd_usb_substream *subs)
> > > > +{
> > > > +     switch (subs->stream->chip->usb_id) {
> > > > +     case USB_ID(0x0499, 0x1516): /* Yamaha ZG02 */
> > > > +             /* capture packets: [u32 seq][u32 len] frames [u32 se=
q] */
> > > > +             if (subs->direction =3D=3D SNDRV_PCM_STREAM_CAPTURE)
> > > > +                     subs->pkt_offset_adj =3D 8;
> > > > +             break;
> > > > +     }
> > > > +}
> > >
> > > [Severity: Medium]
> > > Can setting subs->pkt_offset_adj =3D 8 cause an out-of-bounds read pa=
st
> > > urb->transfer_buffer in retire_capture_urb()?
> > >
> > > retire_capture_urb() advances cp by subs->pkt_offset_adj, but unlike
> > > subs->stream_offset_adj, it never checks that bytes >=3D subs->pkt_of=
fset_adj
> > > or subtracts subs->pkt_offset_adj from bytes before computing frames =
and
> > > copying into runtime->dma_area:
> > >
> > > sound/usb/pcm.c:retire_capture_urb() {
> > >         ...
> > >         cp =3D (unsigned char *)urb->transfer_buffer + urb->iso_frame=
_desc[i].offset + subs->pkt_offset_adj;
> > >         ...
> > >         bytes =3D urb->iso_frame_desc[i].actual_length;
> > >         if (unlikely(bytes > urb->iso_frame_desc[i].length)) {
> > >                 ...
> > >                 continue;
> > >         }
> > >         ...
> > >         frames =3D bytes / stride;
> > >         if (!subs->txfr_quirk)
> > >                 bytes =3D frames * stride;
> > >         ...
> > >         memcpy(runtime->dma_area + oldptr, cp, bytes);
> > > }
> > >
> > > data_ep_set_params() allocates urb->transfer_buffer to maxsize * u->p=
ackets
> > > with no trailing padding, and prepare_inbound_urb() packs the packets
> > > back-to-back.
> > >
> > > On the last packet, a full-length transfer where (actual_length / str=
ide) *
> > > stride + 8 > length (such as 144 bytes with stride 16) causes memcpy(=
) to
> > > read up to 8 bytes past urb->transfer_buffer, which can fault or copy
> > > adjacent memory into runtime->dma_area.
> >
> > This cannot happen with the ZG02 itself. Its capture endpoint (EP 0x81)
> > has wMaxPacketSize 124, which is below the 144 bytes that
> > data_ep_set_params() computes from freqmax, so each packet slot is 124
> > bytes. The largest copy is then 124 / 16 * 16 =3D 112 bytes starting at
> > offset 8, ending at byte 120 of the slot, and longer packets are
> > dropped by the actual_length > length check.
>
> In the case of a USB device, a malformed device descriptor can be
> passed easily.  That is, you cannot assume such a safety just
> depending on the device ID in general, unfortunately.
>

Understood, thanks. Looking at it again, the overread is not specific
to the ZG02: retire_capture_urb() advances cp by pkt_offset_adj but
still takes the frame count from the full actual_length, so the
existing E-mu quirk (pkt_offset_adj =3D 4 at 176.4/192 kHz) has the same
problem with a malformed packet.

So I plan to send v2 as a two-patch series: first a fix in
retire_capture_urb() that subtracts pkt_offset_adj from the byte count
(as is done for stream_offset_adj), then the ZG02 patch on top of it.
Please let me know if you would rather have it handled differently,
e.g. folded into a single patch.

>
> thanks,
>
> Takashi

Thanks,
Daisuke
