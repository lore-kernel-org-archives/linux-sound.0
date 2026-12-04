Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796393112;
	b=kdBF2MSAK/zRcX0DalKwoydcMhM4TAOj2tckwG+UacF8BoD0Bs36pKBubCDNfJwq7FtF
	 bVbg6z77sg2QH/8VlMR3Fb3Ti1H9GmeOC9InKrrPOPSgrj69wcbT11puaiM/xHD5Mt31H
	 vwXvhBF42n5C2HE/pqFAigbTOOPuh+/IxGbScFn29qqJYiOM2zEuUai8YF3f0pHTUWpY8
	 S55fba8c17Oo5lX0ujBygaJ20EwGonnEabO85ZgXketthWkUTYHg5ZGa3srw4u+QZyCUz
	 0a6+AKUgEjQbhSyrFruv5LDx6MPxO9e9KreJHL1AOsKGYjyslJXHesHf4IdP/TwdSVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=7XlIfqmbD/RYIYr0VeMwZxfc0qFlJy5hEUcOIDvLL5s=;
	b=PxRr6MVRR8Y1/7t8hatmXJCX8C8wzfASckcUbe2RHHOtrCBZntMBtPiStDdlOj9bAhEm
	 I+etxwWrXy+i9X6ttGrjRZRsZC+02f+MUc6gP/y4nZmWDgTg9MKzLQbTZChvWPceojeNc
	 uIHLQapZcratbHJAILbPoF/kmzjD+0VI/rOM90OxcbTTT5ExOXTpq3feWXDH+9ekA34b5
	 oep5lozJIJiP1sMyQOwMBAwLJOUJGFtdrl1MXVyWz0q+aTTZYMWgPpItkleWXxnLznXnl
	 nA4NRrAy2aCDD9EAQNzBgx3Zr6v43wYHtiB/D5jd7OkxghXkPYBFe91K64neMcbtU6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SClsYzbA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B9C606A32C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 14:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B9C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SClsYzbA
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c521de65d01so168548166b.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 06:05:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796393111; cv=none;
        d=google.com; s=arc-20260327;
        b=o3VMgwrudfY0RYxA/9QeGPHln01OR8MA169VDY7xngEkfd3vTXdjCbG6S5kb9chJbm
         H1DYn09ShCx5rg0kvai+9azeeByPV7Bbta+ByP/CQS2wDLjZXUCreh0+6iKaUv1qd7gU
         WhJme/XdQAuWKLiMOTfdjXPCf8hA05kf2O4ZSlUyWqEChiYpasTHuJrryurzL3Z9jbIE
         BRdrz4ZXS1iGMII3ry5VOTS+EoJ9bNsVOvtxE4Bj2CmzvLgaVT5pkYQi3073rDipE2wT
         DlpIs2aajBAETFjezO/2r56p3+SLfLMX8fKdcFh69JDO4ecS0gfR6ZRa94QoJiAtn/HF
         IqRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7XlIfqmbD/RYIYr0VeMwZxfc0qFlJy5hEUcOIDvLL5s=;
        fh=dIa14mo0ctjVOsnc3EfAo/LUMQYyxk9Ancum/yTKJik=;
        b=l9t/YNo24TnCnCBdZbMjTryk+AfbMtAqgdImtFkpul9R1xyWBR3DXD4fTXmJY17zRg
         GsnrbipS/HylVCixal0oUq2wrwvseuBKdi6IN/MUecJpKzLEHQC9KGCIDxtqmEOiUepe
         JNpo0eu0vpB9PG0//XdNt1eo7D0E85DIu3WMn0iOs6Mv7g/1vg21X99851hul2Uz17TB
         K3pRj/3AW+Csbzw2IpTdOQxoCCcs71PgXv5eOWLn3pP9tpo2m1ueoRb8ZB7ufASwIzwg
         E7uONppoaErclGfrtDYtHtQ+kFU6QM3hHWa3VQ3iXb4+tVqzIGNaHFP+GImkHKriCTWl
         uHug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393111; x=1796997911; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7XlIfqmbD/RYIYr0VeMwZxfc0qFlJy5hEUcOIDvLL5s=;
        b=SClsYzbAYZj5kKgP4uK39W10xR3NztkVtEcHbADzy8wum6BU1Y+InsId4G+udK3DlG
         583lNC2xkpwy3ACW7FbG31xSAdioSDwZvbZQ26srqU3TB3ZMUmCxHGJs+/YVwyoBCXj4
         S3oKWPzoNKmgWta+cfor1BV0O2CeYHOXIiBfEF4UIPf3GDwy0keO0g8x1mKlkkR2Cp2w
         d7wwrH3TlzBZOgIdLXySEdXMJjT5OzhC11gze856Pmh7iHkpdFnCnSB5GtQTzJiPsTGQ
         ONhBTmQj4tYz2PfuueBat5ZWO7JzoDD72U+TvX+Q+UPsPpSUXKXS2BwW2zmKln2XcLkR
         CYHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393111; x=1796997911;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7XlIfqmbD/RYIYr0VeMwZxfc0qFlJy5hEUcOIDvLL5s=;
        b=bIiq94Zdy9DYwV28nS3Q/dwmejcZdwjvjMCTSqlBC7FNC1/Pe1fkb22aMXxkbOw6D0
         HImOV3t49pMS8vPvuY2EWDyuF1S3/mIVnN8vmMMOQHh099sl1nV+J7FuQw2VNpQxikIb
         Nm5x7kYDXs0H7xmY9yUWBe2rp3g6RU5lczmgffHKQ/QiCybOpkWb+M0pJj5v3FgKcEHp
         Fw1w44NCIMsBfU6CpJmPHiu1eL7S9dfDmu50CUAFSOqbZKsHcZUTiDyOIXbWQSreAqlk
         DAxq/N3Idu1M1CN2uurrw9Z+sAnyrjD3xyYdYCCSTzMFvPTtFloIgM0VC55yKRk7SKRt
         Z9jQ==
X-Gm-Message-State: APuU4Z8HeWD9+hl7RSawd/S62VFoZKmC2ztOiVVezUZu2pfGqBtuIQgW
	Nil78SA66pmXUnARM/xcnYgM+SLmGKfH+zpZuPEB18Jm3ogpiyP/FEF3kx0HxFhJzNqrXXp5Pz1
	bZnHmiX5HP63K73VqzzS4Ub3+hYfX2Q4=
X-Gm-Gg: AZFdTZcUvbse5NXbbe/Or5AJ8MqeGSSIURW6jKdyuEul3nbd9/66KsrRoWaPbxXn7w0
	4dRLOPqq8acRIsw2/eB0e62fhbw59KpaqGFBLkNjyF/7M+TmolrV6FJtO9Rp5R3d9XnHZKsaIF2
	2LtANh6gOcvexGa72az/qT6h8bin/elqbfVOfY/JN5DFmDIUkxdqsn0ViR3ENZhXGxSVxOIQt+L
	Ue0iIa6HWM+m4cZEPzbl+oOEPfPOmvmmO00ZY1gr1si6hcwzpabJF/yreYS/gz3ij1TAvybkSW0
	CezqIwVlctjrYLrQTZzqjTDxbtg9D/U/NdcUyKO6D1kLO97l9fiRosKyq6EnVTqYAaH/jf59Lkg
	VnP8FQLxTGw+S/+6DLKzip/dw/O8XhwJ8NuQ=
X-Received: by 2002:a17:906:ba97:b0:c24:4128:c19f with SMTP id
 a640c23a62f3a-c5262489860mr157391166b.11.1796393110359; Fri, 04 Dec 2026
 06:05:10 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204133429.247377-1-yamane07ynct@gmail.com> <sashiko-outbox-249903@kernel.org>
In-Reply-To: <sashiko-outbox-249903@kernel.org>
From: Daisuke Yamane <yamane07ynct@gmail.com>
Date: Fri, 4 Dec 2026 23:04:31 +0900
X-Gm-Features: Aa3M54pdHbiHtogP_kU4qGWJmV3RZkHYTWO5hZFxAMgoJK6z32nyNG4YnajM5lM
Message-ID: <CAHZ3=rqmYyCu7uT3dxiE2jKZHUrebL6h6Qni=Lchzn-Rp50cOg@mail.gmail.com>
Subject: Re: [PATCH] ALSA: usb-audio: Skip packet header in Yamaha ZG02
 capture stream
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Takashi Iwai <tiwai@suse.com>, 
	Jaroslav Kysela <perex@perex.cz>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=E5=B9=B412=E6=9C=884=E6=97=A5(=E9=87=91) 22:52 <sashiko-bot@kernel.org=
>:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ALSA: usb-audio: OOB read in retire_capture_urb() with
>   pkt_offset_adj
> --
>
> commit 4f42e1ac4fec821d619625b40ff2e9b8d0f517f2
> Author: Daisuke Yamane <yamane07ynct@gmail.com>
>
> ALSA: usb-audio: Skip packet header in Yamaha ZG02 capture stream
>
> This commit adds snd_usb_set_pkt_offset_quirk() and calls it on every
> snd_usb_pcm_prepare() to set subs->pkt_offset_adj =3D 8 for Yamaha ZG02
> capture streams, skipping the 8-byte header at the start of each
> isochronous packet.
>
> > diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
> > index 0694c02558fea..ab149b22778fb 100644
> > --- a/sound/usb/quirks.c
> > +++ b/sound/usb/quirks.c
> > @@ -2138,6 +2138,23 @@ void snd_usb_set_format_quirk(struct snd_usb_sub=
stream *subs,
> >       }
> >  }
> >
> > +/*
> > + * Called on every prepare. snd_usb_set_format_quirk() runs only when =
the
> > + * data endpoint is newly prepared, which is not the case for a captur=
e
> > + * endpoint that a running playback stream already prepared as its
> > + * implicit feedback source.
> > + */
> > +void snd_usb_set_pkt_offset_quirk(struct snd_usb_substream *subs)
> > +{
> > +     switch (subs->stream->chip->usb_id) {
> > +     case USB_ID(0x0499, 0x1516): /* Yamaha ZG02 */
> > +             /* capture packets: [u32 seq][u32 len] frames [u32 seq] *=
/
> > +             if (subs->direction =3D=3D SNDRV_PCM_STREAM_CAPTURE)
> > +                     subs->pkt_offset_adj =3D 8;
> > +             break;
> > +     }
> > +}
>
> [Severity: Medium]
> Can setting subs->pkt_offset_adj =3D 8 cause an out-of-bounds read past
> urb->transfer_buffer in retire_capture_urb()?
>
> retire_capture_urb() advances cp by subs->pkt_offset_adj, but unlike
> subs->stream_offset_adj, it never checks that bytes >=3D subs->pkt_offset=
_adj
> or subtracts subs->pkt_offset_adj from bytes before computing frames and
> copying into runtime->dma_area:
>
> sound/usb/pcm.c:retire_capture_urb() {
>         ...
>         cp =3D (unsigned char *)urb->transfer_buffer + urb->iso_frame_des=
c[i].offset + subs->pkt_offset_adj;
>         ...
>         bytes =3D urb->iso_frame_desc[i].actual_length;
>         if (unlikely(bytes > urb->iso_frame_desc[i].length)) {
>                 ...
>                 continue;
>         }
>         ...
>         frames =3D bytes / stride;
>         if (!subs->txfr_quirk)
>                 bytes =3D frames * stride;
>         ...
>         memcpy(runtime->dma_area + oldptr, cp, bytes);
> }
>
> data_ep_set_params() allocates urb->transfer_buffer to maxsize * u->packe=
ts
> with no trailing padding, and prepare_inbound_urb() packs the packets
> back-to-back.
>
> On the last packet, a full-length transfer where (actual_length / stride)=
 *
> stride + 8 > length (such as 144 bytes with stride 16) causes memcpy() to
> read up to 8 bytes past urb->transfer_buffer, which can fault or copy
> adjacent memory into runtime->dma_area.

This cannot happen with the ZG02 itself. Its capture endpoint (EP 0x81)
has wMaxPacketSize 124, which is below the 144 bytes that
data_ep_set_params() computes from freqmax, so each packet slot is 124
bytes. The largest copy is then 124 / 16 * 16 =3D 112 bytes starting at
offset 8, ending at byte 120 of the slot, and longer packets are
dropped by the actual_length > length check.

A device that claims 0499:1516 with a larger wMaxPacketSize could
trigger it, and the same applies in principle to the existing
pkt_offset_adj quirk for the E-mu devices. If you prefer, I can send a
v2 that subtracts pkt_offset_adj from bytes in retire_capture_urb() and
drops packets that are not longer than the offset; the ZG02 frame
counts stay the same ((108 - 8) / 16 =3D 6, (124 - 8) / 16 =3D 7).





>
> Dropping packets with bytes <=3D subs->pkt_offset_adj and subtracting
> subs->pkt_offset_adj from bytes before computing frames in
> retire_capture_urb() would prevent the over-read while keeping ZG02 frame
> counts unchanged ((108 - 8) / 16 =3D 6, (124 - 8) / 16 =3D 7).
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204133429.24=
7377-1-yamane07ynct@gmail.com?part=3D1
