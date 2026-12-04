Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796403098;
	b=aE7oqlzFWJBzG3r3ZQI60k2IdxbcSViY3yexHnDgploeaFyKI0SywUGmdBOin4hdY1nu
	 P2SarIcoFLCUcRbdqbnHfLFynpsJ8LSonzo2MbiehG1/d/QfQgVypeJWbudi/+/to8L6W
	 lDUQ9iBLc8O72/2El5G7VHXpdP+hK0U7aCHvB4NyUWGM4n/P0FX7BU8n2n54DEjlBMMn6
	 EVYNNxWvReV78JpcLEu4li5MFHz40fUp+Lu7No2N+LzLAMeiyJcYkh/xmh2J6xlJdffIf
	 afcEEPQMv6arpOfsDPOZ4FO9cWrPnJ1kYvYcBPRP+yKhrybizNiLSOm8ZRyp0ajIAsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
	b=46FH6/vCWg/CsEXpBsQnRZt4zJIR8FZTaKGmc6w56lCu0c9azO2LbAtYWJdEEorBHM9P
	 PkGQ1WtyTdooPgi+kNLUr2I4PuqLIuMD3VWlV6VryhtzrzvhD9ZIv4B+TZwDVwg0DLAX5
	 jLJ7+DyoQ8q7neSq8EaDtahfdHrnnFJCcMR+tdYYqobl7VnX2vmt5QVboU/kGZdXFJR7V
	 9fMZRRJV30E+c+XMM7XMyfDMH58G2VpddePCMYrdt+k7W3CYLCyjCTxcTOLbT0XzKW4Wl
	 q6uOGaQJGhDDayp8lPagzQHLsDVoi8ng4R7vZ66TzmaVubhEm1SOmNjb+GkwJIgAZPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUSZP06Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C03606A330
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 16:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C03606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUSZP06Z
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso1456164a12.3
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 08:51:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796403096; cv=none;
        d=google.com; s=arc-20260327;
        b=N0mE1mKBCOSMS6Si/1w4kAhAnhlJbX/lRbTmhH5OL0a1f+V+dSWPTPEagW38e47JeY
         xeq5rJptr5IWBlDrkBm9qGj0KSCX0OO4xiSMQ7y9c5gbRE0yGOUupEY8+L7erNV8wvqA
         FV9KWpOftAoQH9rMmhXrHC6svZ0F1zuyHG0TM7Uk75P4vwpNLvRzcCpsqN2jnbBSBWp/
         AbI/ksuAhaDDfK1ZFmNfDnD3iCRP3nPMQBf6Y5V4bN0jDsafqX5AaaW6aiFrUU8VxsMq
         evSheKTieb6GAyoWLrPkTnb+A5wW/1wzWshkXSLbUlu8LrxZcprOHrcaxJnNZdtTXiIM
         3nkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
        fh=kl11Fac4t7tPMywMIuNehCNjjCJXezQflMbd8n1eQAE=;
        b=PM3RGK+emJaMmOdpCU5yniluoR2JR8Q/+j9HcWHdZFyaaOtgVNFjFsdZrLRttxLNxr
         5sYky8GEszLJ8BbJ66Cry1YmY8z+uy1v5bnKtan+R9Jl3joydBly442kKXYm3gn+FqRg
         sja4ntktKs4DaenkWhDGXw12Synktf2JbWXnXaFBa8c0ZivRyNIhoPppzPU9amS8B3ae
         25KVSGU+/Sel2QufmaLqay7xZxqLYijKSX+c5yKWjFujLr7NNSKW5qMrNBEho4soZ4hq
         NUYPHkj6Z9kSGZ3DGYqc820twRBwBeTBqtniv4xzXOwFHHGEcrKx1kK1ZlCdDKbiK6T6
         4LIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796403096; x=1797007896; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
        b=mUSZP06ZF8K2iB/GSep3t/DWm+aTFJ86VUJbJ/o7kZP/uvBXu48eRvlHk8A5XQMwca
         mjcMCLZAwnVGnawByXj8ho4oxiqoKt4+LHqF8WYRDwNiLKc9FxO1KqmGrmbvBjGV0kvq
         lIiWSfkGDxl+izg2qWesXPVHV3tvjDTPMONvY1dhUtqlYSsICvG19nksxENoG7cilPTt
         Y9p7Py0995Be70uRFvRkfYFpirLuk7fg/f+1PjabywVY4tyPdqJPX4AtofZ/hUwt07F4
         SK9AXbLW1WpdN+HcjAnygtHJvdNhxyM3LJlAIyRhwg+DSiu9T/1em5Pk2NKqJkU9nyek
         ay0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403096; x=1797007896;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
        b=l7Po4Ou/Ev4FrgCB4QM9hcPDDE8k4T4bu8am0fQGyFtCAFcDOawbPhDFXDWRMnjmot
         lG7uSi7FXINsw1b6ow9DlFHrMAA0QHPRLbC4y/QoVpSp8iPBG4cUWJHd7iwBzUgKJ3ZP
         yIlg5cokYa8JMtxEwVsJk3cyAuQ/YWlbs3P8TBpTADUfXXoVuH5cePsemm3glSLUY5AN
         jKBcBk7XLIz/vY0mBqhG0oZxYVQ2ES31XcQkQ5WgZt3ZOwr+u9O19vmRyB7Y2ajej30y
         ilfkzq/6knYdScbwz6xRQLN6aqDSQu1jKtHrCNRUAEo4eIS7iPI+TjsgJ+ipi/udYxnx
         Sr6Q==
X-Forwarded-Encrypted: i=1; AL+hErFBEbbDqGjpGpyYyPVUSi+VKiaQ/iea8l+RiiUChKPA/9DFu5LSlNzcw0jxb6JwzxXlLlY0nlM6Xw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+FSIaaXyVLjVRW9WxEUCKGgGkSYOsNqYl8rt6A8Z0c+joPZCoJ
	Bdo1CDA1rRtWGCnkktLQpBqESIGcDUjToZ829OgnRtQUqZt6c5v+y8JHpP2T/ZgXrm6bdA2wdFN
	/Rm11R+QvqU9CJ6MrdOkO5nzSZeexm+4=
X-Gm-Gg: AZFdTZdKgH+2fYtLqclFQL5T5wukvcw5YEr8wmedfTYXoOzsGhi1dUoG/iuxWTEzkiS
	FhDjbqe0NEq0SWMuOjSFFP+qQsxx7k6+y6NJESj8qYQ+fkJy/2dhiHEeuYR4rD81btAji+m52gC
	T9raCbMfsjo2zMKUDQntR/K6dY+x9fAICMSAfTI1t4mMqSOP5qXkJSxcDCYcYR8hoOz6FVchTmV
	sWUJX727HL/HyhxXY3FoWp5h0wQDg2VdWg03Xxgn/MHsxhR+NCgaHMTaOAt/6EbzgsrVgKDQEBH
	81edushHMkdxN1sDKBeOCkbO8gSBkGJPUfy7AtDd5JTDTQ85NQcmbLIq4ZiosrQSY2I4eiVaUhg
	jnBjazauwlmn/A0KZuu0AfSdQpOI071x0WcM=
X-Received: by 2002:a05:6402:4445:b0:6ba:85f6:9b4b with SMTP id
 4fb4d7f45d1cf-6bcc125d15fmr1850886a12.41.1796403095743; Fri, 04 Dec 2026
 08:51:35 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118104935.1716-1-linux.amoon@gmail.com> <20261118104935.1716-2-linux.amoon@gmail.com>
 <awS8c3RFkv1D07dc@aurel32.net>
In-Reply-To: <awS8c3RFkv1D07dc@aurel32.net>
From: Anand Moon <linux.amoon@gmail.com>
Date: Fri, 4 Dec 2026 22:21:19 +0530
X-Gm-Features: Aa3M54q8QL3GEx5LtmV91E_Y2ckxKIY5BCaYULjfx5j4VnsA84tG-f-ny5C8eKQ
Message-ID: <CANAwSgSbA4h72k33EsHk22eVez8=UG3RBEaP1KmQJvJoAPLTQQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] riscv: sbi: Register SRST handlers with firmware priority
To: Anand Moon <linux.amoon@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Sebastian Reichel <sre@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	=?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <rkrcmar@ventanamicro.com>, 
	"open list:RISC-V ARCHITECTURE" <linux-riscv@lists.infradead.org>, open list <linux-kernel@vger.kernel.org>, 
	"open list:I2C SUBSYSTEM HOST DRIVERS" <linux-i2c@vger.kernel.org>, 
	"open list:SYSTEM RESET/SHUTDOWN DRIVERS" <linux-pm@vger.kernel.org>, 
	"open list:RISC-V SPACEMIT SoC Support" <spacemit@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"

Hi All,

Gentle ping. Any more review comments on this patch?

On Tue, 24 Nov 2026 at 03:51, Aurelien Jarno <aurelien@aurel32.net> wrote:
>
> On 2026-11-18 16:19, Anand Moon wrote:
> > The SBI System Reset (SRST) extension currently registers its poweroff
> > handler using register_platform_power_off(), which assigns it a lower
> > priority than the default PMIC poweroff handlers.
> >
> > On platforms where OpenSBI handles system poweroff, a PMIC handler may
> > run first and perform I2C-backed regmap operations in atomic context,
> > triggering invalid wait context and scheduling-while-atomic warnings.
> >
> > Register both SBI SRST restart and poweroff handlers using
> > register_sys_off_handler() with SYS_OFF_PRIO_FIRMWARE. This gives firmware
> > handlers precedence over default-priority PMIC handlers and avoids
> > board-specific workarounds in individual PMIC drivers.
> >
> > Defer handler registration to a device initcall because sbi_init() runs
> > during early architecture initialization, before dynamic memory
> > allocation required by register_sys_off_handler() is available.
> >
> > Preserve warm and cold reboot selection, retain the existing legacy
> > poweroff fallback, and report handler registration failures.
> >
> > Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>
> > Cc: Aurelien Jarno <aurelien@aurel32.net>
> > Suggested-by: Aurelien Jarno <aurelien@aurel32.net>
> > Signed-off-by: Anand Moon <linux.amoon@gmail.com>
> > ---
> > New patch:
> >    Link: https://lore.kernel.org/all/20261110061429.2036-2-linux.amoon@gmail.com/
> > ---
> >  arch/riscv/kernel/sbi.c | 43 +++++++++++++++++++++++++++++++----------
> >  1 file changed, 33 insertions(+), 10 deletions(-)
> >
> > diff --git a/arch/riscv/kernel/sbi.c b/arch/riscv/kernel/sbi.c
> > index af1ccea222f1..ab6e5bf25411 100644
> > --- a/arch/riscv/kernel/sbi.c
> > +++ b/arch/riscv/kernel/sbi.c
> > @@ -512,23 +512,50 @@ static void sbi_srst_reset(unsigned long type, unsigned long reason)
> >               __func__, type, reason);
> >  }
> >
> > -static int sbi_srst_reboot(struct notifier_block *this,
> > -                        unsigned long mode, void *cmd)
> > +static int sbi_srst_reboot(struct sys_off_data *data)
> >  {
> > -     sbi_srst_reset((mode == REBOOT_WARM || mode == REBOOT_SOFT) ?
> > +     sbi_srst_reset((reboot_mode == REBOOT_WARM ||
> > +                     reboot_mode == REBOOT_SOFT) ?
> >                      SBI_SRST_RESET_TYPE_WARM_REBOOT :
> >                      SBI_SRST_RESET_TYPE_COLD_REBOOT,
> >                      SBI_SRST_RESET_REASON_NONE);
> > +
> >       return NOTIFY_DONE;
> >  }
> >
> > -static struct notifier_block sbi_srst_reboot_nb;
> > -
> > -static void sbi_srst_power_off(void)
> > +static int sbi_srst_power_off(struct sys_off_data *data)
> >  {
> >       sbi_srst_reset(SBI_SRST_RESET_TYPE_SHUTDOWN,
> >                      SBI_SRST_RESET_REASON_NONE);
> > +
> > +     return NOTIFY_DONE;
> > +}
> > +
> > +static int __init sbi_srst_sys_off_init(void)
> > +{
> > +     struct sys_off_handler *handler;
> > +
> > +     if (sbi_spec_version < sbi_mk_version(0, 3) ||
> > +         !sbi_probe_extension(SBI_EXT_SRST))
> > +             return 0;
> > +
> > +     handler = register_sys_off_handler(SYS_OFF_MODE_RESTART,
> > +                                        SYS_OFF_PRIO_FIRMWARE,
> > +                                        sbi_srst_reboot, NULL);
> > +     if (IS_ERR(handler))
> > +             pr_warn("Failed to register SBI SRST restart handler: %ld\n",
> > +                     PTR_ERR(handler));
> > +
> > +     handler = register_sys_off_handler(SYS_OFF_MODE_POWER_OFF,
> > +                                        SYS_OFF_PRIO_FIRMWARE,
> > +                                        sbi_srst_power_off, NULL);
> > +     if (IS_ERR(handler))
> > +             pr_warn("Failed to register SBI SRST poweroff handler: %ld\n",
> > +                     PTR_ERR(handler));
> > +
> > +     return 0;
> >  }
> > +device_initcall(sbi_srst_sys_off_init);
> >
> >  /**
> >   * sbi_probe_extension() - Check if an SBI extension ID is supported or not.
> > @@ -677,11 +704,7 @@ void __init sbi_init(void)
> >               if (sbi_spec_version >= sbi_mk_version(0, 3) &&
> >                   sbi_probe_extension(SBI_EXT_SRST)) {
> >                       pr_info("SBI SRST extension detected\n");
> > -                     register_platform_power_off(sbi_srst_power_off);
> >                       srst_power_off = true;
> > -                     sbi_srst_reboot_nb.notifier_call = sbi_srst_reboot;
> > -                     sbi_srst_reboot_nb.priority = 192;
> > -                     register_restart_handler(&sbi_srst_reboot_nb);
> >               }
> >               if (sbi_spec_version >= sbi_mk_version(2, 0) &&
> >                   sbi_probe_extension(SBI_EXT_DBCN) > 0) {
>
> Reviewed-by: Aurelien Jarno <aurelien@aurel32.net>
> Tested-by: Aurelien Jarno <aurelien@aurel32.net>
Thanks for your testing.
>
> --
> Aurelien Jarno                          GPG: 4096R/1DDD8C9B
> aurelien@aurel32.net                     http://aurel32.net
Thanks
-Anand
