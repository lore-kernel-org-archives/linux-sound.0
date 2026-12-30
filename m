Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798646666;
	b=WKfN8PT6eLM54paKDQ67RwvpxrNbOlKXK05Dq30pdD7qAiH6kaFZekpDX7Nl8L0Qt25l
	 oAHDljTkUZhWbixKDkJCQssPLum3J3RTl1M2EgVp9/diRds40gANInjOznuUp6dJEuGWH
	 lnH+8Tzc3hFRnYuGfdWFnqSabrohxwFDTIaGS4XFlm/4n7JF5kWK260ZUf/n8tY5o3rlP
	 V8yBtgjErwWvjzQ4QAwZN6gSxxbs5bO7IvmX/rOpavaej2TYoJxvulJnOzqxfod20zHJO
	 npftMNs6DLrWaQk0RRV/wJr8mJLHmO9F6NTmp+xqAQBGE2bBPTEPZwmFDUa2rJ4RB8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=i8EKa2KFknPuGFAH0Qv1bubfOmYceM8KepsB8Kn/OXM=;
	b=qCNXLAS40sS93zK+C8OEPFOxw00nhU6esBsuIhOXt84yO08jmdgsB2p3Iky6a+JaMKb/
	 +Shq3MnGQygKKhAgAUTqMceg1UeHp/6/dnU2KX75qfcGeOPNIpywy5O/VT9GtvsohY8uz
	 fMEl21KrpRh1MwYyvkIaYktItE65hAT6wL6QmWbq9PUBSMUE9zasI5fs9xi7J/84LQpCG
	 gIlaFyCgijTMAarsFSuO2jOzhgrTAHxjXnfcDv8pBN+kjmum/bJqDrFrIUyL0tavSk17+
	 HPq32s0CEIswhojj+ikXb/ufFP+7nS9gvMZus8dLZW8AzIko90WFK43NvsO0pDfKdOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHvargkv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.67
Received: from mail-dl1-f67.google.com (mail-dl1-f67.google.com [74.125.82.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D97E606A683
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 16:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D97E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHvargkv
Received: by mail-dl1-f67.google.com with SMTP id a92af1059eb24-1c00498b978so4186432c88.0
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 08:04:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798646665; cv=none;
        d=google.com; s=arc-20260327;
        b=Gcnls7a79mG69JL7OL+Vc0iyOS5pCEXObAS1lLe+xnNXDWwG+OShkVnINF/9AHeE3P
         8wFkKDQpliA9TFkN147hXbceeKMMWgeEmQm0eLvVoS2JlYqMZF90fmMce4jBQXCa5nav
         iUr3bPHaq2Zx1tBBZi/cRd4kjAxyO2EUFwOKOGkwh8vBDUbuWcLbvnSwMl7OdU4pWEqG
         +Vp3SjB1pid4AT0Glb+TWlCvaJh1swARED6tEjUPILl2qCdKsFJ74UErbf5ereawNllJ
         r2u79y/k2OPgoHLhL/BVfqore7Y7sFPaLKRkb7VB737jADmJ0E3P5RwyToFJWJVMNzu9
         OPGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=i8EKa2KFknPuGFAH0Qv1bubfOmYceM8KepsB8Kn/OXM=;
        fh=n3Mht/ImiS3JHm33PWOtl0zU00sN0SO5rsOdLaI+V5s=;
        b=PyaYAMHPke73UGcuAAym4qTRR5YS7hNsROsN/Q6l7OYZDrrnDxyFQf2dVdkrkYFxIg
         himovsrMRqekkGXVP58t7/nzGjZVsL27vT1DJvvAbmROiywGBBPScdkgr5G0x8NGyFAG
         em7Y0eUJNh/0tL60rSBbJPrJaIpr7+sK31cwWZElfTKhRerk7BeculPt55yDGhwrgSTO
         59sJQmGGg6TiH7nS1aMf+JDIVPTYJ54/jQsOYVqEaVOQ8C+KrRo4aoP1Ob3lGFIhUcRg
         gDOo7jIjcOI+YcL4bbs10kvmXDt/IstqUhVg3bpgCD2QwPC9QUeLB01NUrcTD1JGh4km
         v3Ow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646665; x=1799251465; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i8EKa2KFknPuGFAH0Qv1bubfOmYceM8KepsB8Kn/OXM=;
        b=cHvargkvEdraLDPjbjaB92fP30FNC+/e1GIY+6RP2wKCWSnZj03DHShL3zT2PUIpl2
         fxSDI9hUzuvvz3ePXEUTWKPvoTeq+t/q0bSTx6qQWNSvN8jYN90wyn2LEx8F9XQhF21m
         xJA+j3qozTWHJSF1YK+JhcylVI4kDwobxhWtkxuqt/IrKuX4pqXUhNMxvqEdjwFpDXnO
         H1CvY8ZKwd+GpYtE+cPJ90ArSMHPNmzc3BxgOt5/O+RO93cWbkld0A8A/+xVlzhO88I4
         r7DW/jPZqKa5P8TUef3lkC5J/2PfJmMXBvWnp9YyF7kz6cnF5vwjT3TQTKaqTuzbGB2P
         P2jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646665; x=1799251465;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i8EKa2KFknPuGFAH0Qv1bubfOmYceM8KepsB8Kn/OXM=;
        b=m3rUaPwC55VKyA8VnadUDFwIicumGZX0p6QoxSwbB5GReL4ydM3Ag7FwiqPFp1y0KA
         sja104gX5/VBHxUy7BvB30aDNAVJZHcyWlaf5C3nHXahWgl3aOPF8IyAoM6a32uOQ+KX
         gSO+AM0rTZfXS1V/OkQ4wqKhbCcRc8rffllsIFMvM0g6pFhTB2ndZsVzYZR8gcr+8YV/
         1P14bKO4VFvClubSMDqsVMFE+9323HtwczrQXylgtfv0sg6/JKCnpaCXdCncWaaskrLt
         T+KJm6aC5J73uhilEBvwSlZSu3ZfU4kddEcyMPtE0UclMwOnDmOULaT49D8pzfsW8XAr
         JUlA==
X-Forwarded-Encrypted: i=1; AL+hErGXvW1UKSmUXU88pMwR8MM0cBkJkNwzK36gf8F8Qv801Uu0If0NsOhC7YfVRrRpzI9PPhmgFN4omcRf+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uF/FDpnagAhBUi4zbo6E6bxEHChU6LcIPmWKX5Hy+o/oPruG9cD
	lf6e7Q5T/Rf7ILE4e2r+srR93lP1+GOGbjSlWKtrvU+dGpik/f89gHYvLNGVLCWC3PtNTVNensV
	e1VaIcxyWTgSwRDDHrw92n43EPsv3zkk=
X-Gm-Gg: AZFdTZd43eyj8qFpaXbqUErDmOj7O0+b3vVXBuy17ODv7A8Nfo4XmXTbf4BWolj/CDo
	EXh/JnSEYbpIlF/g0TfUSbIYhRJkmM+N9Q0g6DutYWUqo3k+2HEvRCPTZFhhCe0A4SkzMJlVZKL
	hhgivq5UP+RKtp0cf9r2907rzp09LLomAf223mx80wHRAQu6J3HVhSVyNDd5jzBWEg81kouuSIo
	UDlPl50c9wO9bBLg6/N0I0aTYuqIToV3Um9jFrFd5xj3nvBQVkFp4+vpGC3zUpul7kKHgNuIt7j
	RXbHAJeX9z/RmrW9O8DjF6EHvktUPWoIGDHs7SioS5Lpcxe2iwgLd5DerfG31o9TvgVNVHSxGGd
	eNagRgSLF0DLmUPDt0C0Gw1r7jw5kGmcH8wgB10i3heUBdec1EqmjOj1UArA=
X-Received: by 2002:a05:701a:cc5e:10b0:182:d0a8:d1a9 with SMTP id
 a92af1059eb24-1c8a6b150e9mr26194083c88.0.1798646665272; Wed, 30 Dec 2026
 08:04:25 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 10:04:24 -0600
In-Reply-To: <a965bf35-5735-4ff4-90f5-9a85edf42a98@linux.dev>
References: <59a8eaf5-d406-4996-8834-e45a8c45516f@gmail.com> <a965bf35-5735-4ff4-90f5-9a85edf42a98@linux.dev>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: wu qianyou <qianywu@gmail.com>
Date: Wed, 30 Dec 2026 10:04:24 -0600
X-Gm-Features: Aa3M54p6dLcu_9I6GUppaLUqQW8OHgR681ceVFuV2epUvzHbfLv7Y80sT7yEs2c
Message-ID: <CAFJmquBr_pwo2kvmrovjQHkAN2Tbf0GjiubFn_xVk_S5wq6FNQ@mail.gmail.com>
Subject: Re: [BUG] sof_sdw Xiaomi Book Pro 14 TM2424 speakers randomly silent
 - SoundWire link 3 rt721+rt1320 bus clash
To: Bard Liao <yung-chuan.liao@linux.intel.com>, 
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: Vinod Koul <vkoul@kernel.org>, linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bard, Pierre-Louis, Vinod, and linux-sound,

Following up on this thread and thesofproject/linux#6055 with multi-day
test results for Intel SoundWire PR #6104 (always setting ACTMCTL.CLDE
and CLSS on ACE3.x+) on the Xiaomi Book Pro 14 2026 (DMI board TM2424,
Panther Lake, BIOS XMAPT4B0P0A0A, Link 3 = RT721-SDCA + RT1320-SDCA).

Summary
-------
PR #6104 (ACTMCTL = 0x917d) eliminates the AC-mode bus clashes we saw on
stock Linux (0x117d), but Link 3 still hits frequent control/data word
bus clashes and parity errors on Battery during active speaker playback.
By contrast, keeping DACTQE cleared (ACTMCTL = 0x117c, matching the
approach in thesofproject/linux#6056 for HP OmniBook Ultra 14 / 8EB4)
ran 5.7 consecutive days with zero clashes or parity errors.

Environment
-----------
  Machine        : XIAOMI Xiaomi Book Pro 14, board TM2424 (V14E1)
  SKU / BIOS     : TM2424-77079 / XMAPT4B0P0A0A (06/17/2026)
  CPU / Audio    : Intel Core Ultra X7 358H (PTL), PCI 8086:e428
  Link 3 Slaves  : sdw:0:3:025d:0721:01 (RT721-SDCA, Slave 6)
                   sdw:0:3:025d:1320:01 (RT1320-SDCA, Slave 1)
  Kernel         : 7.4.0-6-cachyos + exact PR #6104 applied to
                   soundwire-intel and snd-sof-intel-hda-generic
  Firmware / UCM : sof-firmware 2026.09.2-1 (ADSPFW 2.15.0.1),
                   alsa-ucm-conf 1.2.16.1-1
  Userspace      : PipeWire 1.6.12, WirePlumber 0.5.21

Comparison on TM2424 Link 3
---------------------------
Pre-init ACTMCTL is 0x003a. BIOS _DSD programs the exact same timing
fields as HP OmniBook Ultra 14 (8EB4) in #6056/#6104:
  CLDS=2, CLSS=1, DOAIS=3, DOAISE=1, DODS=0, DODSE=1, DODSE2=1,
  DOAISE2=0, CLDE=0 -> stock 0x117d.

1) Stock Linux (ACTMCTL = 0x117d: CLDE=0, DACTQE=1)
   Window : Dec 25 10:26 - Dec 28 18:16 (~3.3 days, 7.4.0-3/7.4.0-6)
   Result : 49 kernel clash/parity lines (34 AC, 15 Battery),
            21 userspace bus-reset recoveries.

2) PR #6104 (ACTMCTL = 0x917d: CLDE=1, CLSS=1, DACTQE=1)
   Window : Dec 28 18:17 - Dec 30 23:55 (~53.6 hours, 7.4.0-6,
            single boot, 12 s2idle cycles)
   Verified live: intel-registers read VS IOCTL = 0x4, ACTMCTL = 0x917d
            both after loading and on Battery (ADP1/online=0) at
            2026-12-30 23:53:22 CST, 14 seconds before a control+data
            word bus clash at 23:53:36.
   Result :
     - AC      : 0 clashes
     - Battery : 41 kernel error lines / 20 bus-reset recoveries during
                 active speaker playback (pcm2p RUNNING):
                 * 28x Bus clash for control word
                 *  8x Bus clash for data word
                 *  2x soundwire_intel.link.3: Parity error
                 *  3x rt721-sdca sdw:0:3:025d:0721:01: Parity error
                 (Dec 29 22:42-23:43: 37 lines; Dec 30 23:51-23:54: 4)

3) Local no_dactqe DMI quirk (ACTMCTL = 0x117c: CLDE=0, DACTQE=0)
   Window : Dec 19 16:53 - Dec 25 10:25 (5.7 consecutive days, 7.3.9-1)
   Result : 0 clashes, 0 parity errors, 0 recoveries across AC, Battery,
            runtime PM, s2idle, and reboots.

Analysis & Next Steps
---------------------
This aligns with Bard's analysis on PR #6104 for HP 8EB4: CLDE=1 fixes
RX clock-loopback sampling (clearing the AC clashes on TM2424), whereas
DACTQE=1 continues to apply the BIOS TX data-out timing qualifiers
(DOAIS/DODS) that remain unstable on Battery for TM2424 Link 3.

Full logs, live active 0x917d intel/cdns/slave register dumps, all 20
clash snapshots, and a proposed DMI quirk patch (matching #6056) are
archived here:
  Gist   : https://gist.github.com/qianyouwu/b4d61e232cef4d308427d898baed8ec8
  Issue  : https://github.com/thesofproject/linux/issues/6055#issuecomment-8226689856

Would you prefer adding XIAOMI / TM2424 (Link 3, BIT(3)) alongside HP
8EB4 in intel_no_dactqe_quirk_table (resulting in ACTMCTL = 0x917c once
#6104 lands)? I can test the combined 0x917c (#6104 + no_dactqe) setup
across AC/Battery/s2idle next and send a formal patch.

Thanks,
Qianyou Wu
