Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798726122;
	b=y0mzKtpSoWa2uXxEr3MSHKIWw1vMcJb2NLmCwlW5h4DiHpL/xOOXVvzhEMG4g1+nTBPW
	 YDrn0x/JY8u2KGMM5pK57KqYKZzeX3ddecbD23zK/E5UfLZnGiCYfFkcoH1BIDW9gqc1/
	 d1rBK9tiyie3BD6Hu1QBiHtk4C3+z+0727+AF2SUdmHQGpZIR7luyIv93oer2epEOrjai
	 0w2ewbpPZhhu2L/nwzIocigAdVh27N05CjhKkMbrReNpC3nMVHa3Fw4AmxMyZotxst2Q/
	 TvIfq2rG6bCbMkDEVewQVJSlIxaaEHNf6FZJ235C9cVvWi+JIaC0SaunUiJCNp3GZkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=i8e9Ae66UaY9mpjWwbCDHKbSOWdnegz1dDa2SSMUBS0=;
	b=XhTX/MzrWn6f4ZrUwD0wDAIPJon5i5O3UdwCDPzHjrWuvXnV0q3RB4uOI2pN29AXwJ94
	 WZFPrlwgprzNe21g8WaSp0zQVjQQwOzBEsehtJQAdPrO9OIRkllb2H4O/w76iRzErYIJa
	 CYT2gKrpSvEBJvvkGiMVCWt0L93+xZZTMgSMEaF00jTYeLJcxq30s21dMyEMYPCyEi6Rs
	 yMyyQv0YU7ki69av4SSJ8XGmF3xjtUWAzh/NmHZ0MJpc7B9J5/lO7mhFNf4OQea9IPGZb
	 FFk40BlxJBmKDgxlu5ZPyITcwvkpxqof8cvUgfXXrda5oGWCRLL+PZSsTF/gPXvAf5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAJx2CZa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A48606A683
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 14:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12A48606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAJx2CZa
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso3771115f8f.1
        for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 06:08:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798726120; cv=none;
        d=google.com; s=arc-20260327;
        b=AFf8QnQRPqBcOBePiMgQjeuYSuc9kKOskpgvtqbmVno9JqDagto72dLx+NHi4kMrNx
         lyQqSZdpnp+p8XuJ+Ihy5zi/Vm+AchN1aIEjVGkHk/l8Rm6n5b7P/cXbOIsXS/hSy8yx
         1wVYA5zn/3qjLEGzSta7CP+Wz+r4A/OfJAVMMGhjdx4qrzDv63wDz9evf/vxUMm7VaRt
         s0VAhDmFeQLbv2xn248+nqFt1G9GsIzTmCfRT+CBpql+0QUvyCZRXlcx2uZ9nE9lAa1L
         O+SJ3YQDvEkzEuUaUcMcyAL7b3Rv8mZS/4gEOSNW7ozwm4fUTiYsH1PYsXRuWC5WA3Ux
         BcdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=i8e9Ae66UaY9mpjWwbCDHKbSOWdnegz1dDa2SSMUBS0=;
        fh=kpr3ikDI9t/iP00V5GxYhsBExhJhFddqJGY75LSRDmw=;
        b=qqA1O3J833R2jwO9WVoN6xsMjmBVckIzkcBgNQUfoXENXJLLzmNkxOIaynYMx/x2DJ
         CfAQyoHQCAZalWJHfllpPAGsvWiQfdoqgKlNunUPAumHKcVVg8PEdgqoihvMkjHm781y
         IrAixzu8+a0EzL2FkaRMaGRS/5CkKaaq3Dop9osgmzQdvFkpE+dlKYyuAK7FRYWr1jgz
         4C9PUcK6ZSeMQtJA3U+fwskg2YvDlW0+Z2cEH0rur4tNO2srAYjzSkt9TubF29Uwps4O
         Xnm8g9T4VH2IFvTxN8m4zWytxcHaZeohj52kGnp6pLIq2K3pJOuU/i40HXr+H8jSFW+K
         f6Ig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726120; x=1799330920; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=i8e9Ae66UaY9mpjWwbCDHKbSOWdnegz1dDa2SSMUBS0=;
        b=mAJx2CZawrO1xYvgDr54slmGG7G66BQuwB5CV/3BDScmRXiJ/Kq7TbOkdlP0ZCHCyy
         jKGgHih0WJXTY2PMZCxorAm8daS3oHtaOz6gPow5+ObGJapvrefqrCB75OzvpUgsBy6e
         FMSMYShwx87+Q9qwehPAobq5jNX6odpXoaw8s5sZmJKbQDxBf1oK7LEOx4BZTx1ukXzH
         DxbA3llfXtnb5uBB8aBT1vtGOTRUItUMm+WoyuVIZQLpvtlpp4YY0nnQrMb6QxL5uvTu
         o+JMRC5gFQvsoIrKxP63VU/t0tSVZKEcDhcmtoWXqeeNrvVZN3KKIau6pjOH/bGW3+JJ
         rJjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726120; x=1799330920;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i8e9Ae66UaY9mpjWwbCDHKbSOWdnegz1dDa2SSMUBS0=;
        b=f525m6E2wd5qCTj92nj+SrLewqr6Iowa+kjRAdM3QHY+gOqIriVaqr3bohAxNy9p2b
         kHvzWzlDAKUEl9guQNzsZqzmaUjlIzf1yiuSnIEsdjiPzrecPKEmEmCNf25p3mosFbNa
         HPy6VmhyJ7yAPSLN3tdxzcq0nMOR1FY5+sUWUVsjhl/6qRN+r4CkUdrsB2yC/lzhUDDN
         XMbK2hY+Ohz/CyYS9PucNa2UWnz6oyCWke0Ehwy8L7Ex3ctMnKJKBw6InPY4PKsDkpv/
         yNzZ4WlDHl3N+9rqparHh1viU56zruPjPHLJA9wINVxHWE/yu7kY9shrDePHRkALngKI
         hYLA==
X-Gm-Message-State: AB4q+uFy+xriapsP/+uJ18VEzVwKvc5Xcmd/lRATjlJi+FNTG4a9DAgR
	cuLcfiAx/nqE8C8Oc2GwOk30X7e0gugIl7l+gcWXukqTgN6sJATOTB+bCjLvmWPj28hSPGoVJUg
	sEryfPORUMUCu3dsy1stjPZcK4etv/y1Q8HNwspE=
X-Gm-Gg: AZFdTZfmtM36i9Ha8JesrilSUWS/MShVNfAmhN1TilLsK99tfo24xS1a4wLIsvLqaMD
	KvdN+/JjIufm1PCPjl2kjSmNLcyKZfuVSqnc8rRxWa6ubgeADL+bT2m2fMyv2LP8GZdz5zEQ9iq
	qgvp927rJpB5JwHWl72K9YDqNiTefWgNE5/79TaT2ryP0OiO3XvQIZ4CW+T/Za64GHAKU/vxXRI
	Rt6/agcKZ+roazF0rg6u2CsxQEtgEnQBqpCi72C0MQ3PFPUQg3Ii+LdDNmQsnXMRy3Zl2Sd8dd0
	J7mQGivUne+bjzLPXad5KZAml3mVuq5t6cp0APydaQVhUAqcjrOrXNzeM8BCatPm7cEQxsz6KIl
	BcYT8+s+KExcYdtiepFnLHdy10rtEtsd4CV1iCushNGk7a3JG35zc0Jlz37MLfi+imGMH5NFCpf
	M3AUDa9tSymE7lC+Rf4yQs/W/wKb94/ahNAs2XIF+LAJK09WjEVlwpNIXVSdCyVSVT5/9cf/OOq
	nRK24BVN3dCbgIG21ueqbFF1hLmCxkDkm4Lu19NKzS9S9sYsDhsxu4uDMS8GQ==
X-Received: by 2002:a05:6000:40de:b0:4ef:c287:d032 with SMTP id
 ffacd0b85a97d-4effe7bd73cmr44514255f8f.28.1798726120330; Thu, 31 Dec 2026
 06:08:40 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Shiv Pratap Singh <shivpratapsingh777.2@gmail.com>
Date: Thu, 31 Dec 2026 19:38:29 +0530
X-Gm-Features: Aa3M54q-9tLW1xjqZL1gWH2NpJotw1NT7V09iWn_QsrwURkMWo8F40LkXoLf0TI
Message-ID: <CABmboBVwhQgd-dqUMDwbOF4f5ZVd3um3hROVf_HiNOMd6M5MrQ@mail.gmail.com>
Subject: ASoC: amd: yc: internal mic not detected on HP Laptop 15-fc1xxx
 (board 8DCB)
To: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

The internal microphone on my HP Laptop 15-fc1xxx is not detected. The board
is missing from yc_acp_quirk_table in sound/soc/amd/yc/acp6x-mach.c.

System:
  Vendor / product:  HP / HP Laptop 15-fc1xxx
  Board name:        8DCB
  BIOS:              F.11 (04/22/2026)
  Audio coprocessor: AMD [1022:15e2] rev 60, subsystem 103c:8dcb
  HDA codec:         Realtek ALC236, subsystem 103c:8dcb
  Distro / kernel:   Debian 13, 6.12.123+deb13-amd64

What I see:
- snd_pci_acp6x binds to the coprocessor, and acp_yc_mach.0,
    acp_yc_pdm_dma.0 and dmic-codec.0 are created.
- acp_yc_pdm_dma binds, but acp_yc_mach does not, so no DMIC card appears.
- The only capture device is the ALC236. Its only mic pin is the external
    jack (0x03a11020).

There is no entry for 8DCB or 15-fc1xxx in mainline, linux-next or the
sound for-next branch as of 2026-12-31. The existing "HP Laptop 15-fc0xxx"
entry does not match this product name.

Adding this entry fixes the internal mic
(tested on 6.12.123):

--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -1055,6 +1055,13 @@
  DMI_MATCH(DMI_BOARD_NAME, "Globefish_RBU"),
  }
  },
+ {
+ .driver_data = &acp6x_card,
+ .matches = {
+ DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+ DMI_MATCH(DMI_BOARD_NAME, "8DCB"),
+ }
+ },
  {}
 };


I can test patches or send more logs if needed.

Thanks,
Shiv Pratap Singh
