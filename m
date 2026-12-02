Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225572;
	b=vnECuizWtAQXwmD0yYibMW0aFei1uxH6H/k3sU2xv9rQe7Ngg2j/ZglCRrlFSX2JEKu3
	 VJsjmGg/a3+lStCBYjTRl30y2Hxc31hKtbJTzJemfrKtu1jA+9G1eOEYE8oubdtzOAvJA
	 7SxB7H7t2kD8wIK3eREEFHQ0Q0bgvtmK/8ZR02VYFSJHyA5seM/hz2jTRETdeYERmSxAQ
	 FVtQBJT50GcHKD4Ry2BW/Dfnw+YPFbgVO69R6s6rK9NztRCtuR/0N68QAypCy3p/ZGt06
	 ErujU0VK3uXnXFWEHhXZtUwpiurFVnHuphevuSlxt7qYa1eiTS9kTDt2tdAJz0yvKbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225572;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=jP6b7TpfEFH0Su8VEue+WEMFG26AcqFfaPYWI5kpYeg=;
	b=JeY8MD05+bbtYi2lAhsh8DgOh+srsQ4svj+pJrCfdlkQW4eG2hlSw+OduDOIFUIzk6rr
	 E75t5okg7ShgP8vWQAHCby1VF1SFIHXI0P+2Q+ot5kfxDSDUJFdzNWTyXhO/dSW1kD8oO
	 PisAmp1jIaQLnXqtI8Uw5fU9e8EbR6deyn5z5eZHHVnsFHqg3sK+uvFsOsF/tkILc+heh
	 cmwDmhFs9Oyohqg95+mN1LvGNagxAQbQ+XKww79e1/o7mEOfVhAaRtGMNT2JmzJEfcFcU
	 uY/ZeyHNBvriH5uwfekKrg380EHaLM/B2v3wwMhCfThIi3wNQybLotsapuTRQIFU0Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fvHVAbP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92735606A32C
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 15:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvHVAbP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E42F91F0092C
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 15:32:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225571;
	bh=jP6b7TpfEFH0Su8VEue+WEMFG26AcqFfaPYWI5kpYeg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fvHVAbP/yRwu4gNDnYqBxwVq099Orx3W0dXJjy7F/GLkeDk+HknAl3xA5Tnl9I94S
	 4AnmG87Gt/Q3PgNSt3KVJmX9dGzNLmr2rphV5gyAbqp8yyF5g1hc3/CXpYx+dNOmiq
	 ElhMFsnSSdZTdqQ6fbyFM0vyaSDkH2ZHUL2Eu6YOtwnI1eRswiZmbY039mJ9nI3KlQ
	 CY6YDF8X8CxsqjBEdeNP1d7GNMp2qQdX8zUoKwe0eQHb4VXxr2xwoZIzByOx0iJlH/
	 Jo+1h9k8VUPG1wRpoNqO9R4Gbiyk+8Pyr0jtxVVaQLH9tK8OMEF0YfzJkQAx0O1Ewm
	 Q7KaqKopu+VIw==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c365b3a5f2so1411255e87.0
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 07:32:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEzhS8CbmNvGxMjEPOFkCXMfj8JXvKv9l6AtfcWThxEyXeK68W4grXHcXPycQ9HhsAQOxf1BK8wRA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/TNSWxlk0Uq4ubCVuzG30z6riwoaMMGqIqGHv3B1mH6j/MHxad
	4500rWrZreA+uEJsTwVsR17zkxKi/TEx85fJvWnLza28nqT7ovlaQ0NZnEOMqxqIEW9akuQfmTc
	hWcLO9f3zdQPiiLRpASMW8ZfU/979JZk=
X-Received: by 2002:a05:6512:3401:b0:5c1:5b62:8bc8 with SMTP id
 2adb3069b0e04-5c36e6c053cmr690540e87.35.1796225570267; Wed, 02 Dec 2026
 07:32:50 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260923022511.24932-1-navonjohnlukose@gmail.com>
In-Reply-To: <20260923022511.24932-1-navonjohnlukose@gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 2 Dec 2026 16:32:37 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jDYcCR=w3yoFtcwsHZAy4umHJ1-8gYW_Fifg+o8aeFWw@mail.gmail.com>
X-Gm-Features: Aa3M54ryO3QosdUtvG0CwahBBXQqgXRtHl0cvtbiWFt3TkbYaHO9PdIuNRW3NfQ
Message-ID: <CAJZ5v0jDYcCR=w3yoFtcwsHZAy4umHJ1-8gYW_Fifg+o8aeFWw@mail.gmail.com>
Subject: Re: [PATCH] PCI/PM: Skip the suspend_noirq config save if runtime-suspended
To: Navon John Lukose <navonjohnlukose@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Mika Westerberg <mika.westerberg@linux.intel.com>, 
	Mario Limonciello <Mario.Limonciello@amd.com>, linux-pci@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000000d84390661a85b3b"

--0000000000000d84390661a85b3b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Sep 23, 2026 at 4:25=E2=80=AFAM Navon John Lukose
<navonjohnlukose@gmail.com> wrote:
>
> pci_pm_suspend_noirq() saves config space unconditionally when the driver
> of the device has no PM callbacks, which includes unbound devices.  If
> such a device is runtime-suspended, the bridge above it may be in a
> low-power state with the link down.  Depending on the platform, the
> config reads then either hang the CPU or return all ones, which overwrite
> the snapshot taken at runtime suspend and are written back to the device
> on resume.

In the first place, there was a time when unbound PCI devices were
never runtime-suspended.  There even are comments in the code to that
effect.

This must have changed at one point, I'm not sure when.  [Which means
that the comments mentioned above are stale and need to be updated.]

But if they are now allowed to runtime-suspend at least sometimes, it
is better to simply runtime-resume them upfront during system suspend
because dealing with suspended unbound devices during system suspend
(or hibernation for that matter) and resume properly would require
more work than just avoiding to save their config spaces.  Which means
something like the attached patch (please test).

> Skip the save if the device is runtime-suspended, as pci_pm_freeze()
> does, since pci_pm_runtime_suspend() has already saved the config space.
> Use pm_runtime_status_suspended(), because runtime PM is disabled by the
> noirq phase and pm_runtime_suspended() would always be false.
>
> Fixes: 931ff68a5a53 ("PCI PM: Restore config spaces of all devices during=
 early resume")

No, it's not this one.   This commit is from March of 2009, before the
introduction of runtime PM.

> Cc: stable@vger.kernel.org # v6.19+
> Signed-off-by: Navon John Lukose <navonjohnlukose@gmail.com>
> ---
> Found on a Lenovo Yoga 83KF (Arrow Lake-H).  A driverless O2 Micro SD
> reader at 57:00.0 with power/control=3Dauto lets its root port 00:1c.0
> runtime-suspend to D3hot.  The port then swallows the ECAM reads in
> pci_save_state(), and the forward-progress watchdog raises a fatal machin=
e
> check at the ECAM load in pci_mmcfg_read().
>
> The same port returns all ones for CF8/CFC reads.  A local quirk hid the
> reader's extended config space so the save did only those reads, and it
> was tried once on each kernel.  The unpatched kernel still died, and the
> patched one resumed with no "restore config" writes for the reader.
>
> !pci_dev->state_saved would only work for one cycle per boot, because
> pci_restore_state() clears it and pci_pm_runtime_suspend() does not run
> again for a device left in RPM_SUSPENDED.
>
> Stable starts at v6.19 because the fix relies on a2f1e22390ac2 ("PCI/ERR:
> Ensure error recoverability at all times").  Older trees still return
> early from pci_restore_state() when state_saved is false, so a backport
> there also needs "pci_dev->state_saved =3D true;" on the skip path.
>
> Tested on 7.2.5 with the root port in D3hot, three suspend/resume cycles
> in one boot.  The unpatched kernel dies on the first.  W=3D1 and sparse
> clean.
>
>  drivers/pci/pci-driver.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
> index e16aa59dd..bdc8bad57 100644
> --- a/drivers/pci/pci-driver.c
> +++ b/drivers/pci/pci-driver.c
> @@ -915,7 +915,15 @@ static int pci_pm_suspend_noirq(struct device *dev)
>                 return pci_legacy_suspend_late(dev);
>
>         if (!pm) {
> -               pci_save_state(pci_dev);
> +               /*
> +                * The bridge above a runtime-suspended device may be in =
a
> +                * low-power state with the link down, which makes the de=
vice's
> +                * config space inaccessible.  pci_pm_runtime_suspend() h=
as
> +                * saved it already.
> +                */
> +               if (!pm_runtime_status_suspended(dev))
> +                       pci_save_state(pci_dev);
> +
>                 goto set_unknown;
>         }
>
> --
> 2.55.0
>

--0000000000000d84390661a85b3b
Content-Type: text/x-patch; charset="US-ASCII"; name="pci-pm-no-driver.patch"
Content-Disposition: attachment; filename="pci-pm-no-driver.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mx6a4mf40>
X-Attachment-Id: f_mx6a4mf40

Rml4ZXM6IDg5NGY0NzVmODhlMCAoIlBDSS9QTTogUmVpbnN0YXRlIGNsZWFyaW5nIHN0YXRlX3Nh
dmVkIGluIGxlZ2FjeSBhbmQgIVBNIGNvZGVwYXRocyIpCi0tLQogZHJpdmVycy9wY2kvcGNpLWRy
aXZlci5jIHwgICAgNCArKy0tCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRl
bGV0aW9ucygtKQoKLS0tIGEvZHJpdmVycy9wY2kvcGNpLWRyaXZlci5jCisrKyBiL2RyaXZlcnMv
cGNpL3BjaS1kcml2ZXIuYwpAQCAtNzM2LDYgKzczNiw4IEBAIHN0YXRpYyBpbnQgcGNpX2xlZ2Fj
eV9yZXN1bWUoc3RydWN0IGRldmkKIAogc3RhdGljIHZvaWQgcGNpX3BtX2RlZmF1bHRfc3VzcGVu
ZChzdHJ1Y3QgcGNpX2RldiAqcGNpX2RldikKIHsKKwlwbV9ydW50aW1lX3Jlc3VtZSgmcGNpX2Rl
di0+ZGV2KTsKKwlwY2lfZGV2LT5zdGF0ZV9zYXZlZCA9IGZhbHNlOwogCS8qIERpc2FibGUgbm9u
LWJyaWRnZSBkZXZpY2VzIHdpdGhvdXQgUE0gc3VwcG9ydCAqLwogCWlmICghcGNpX2hhc19zdWJv
cmRpbmF0ZShwY2lfZGV2KSkKIAkJcGNpX2Rpc2FibGVfZW5hYmxlZF9kZXZpY2UocGNpX2Rldik7
CkBAIC0xMTE0LDggKzExMTYsNiBAQCBzdGF0aWMgaW50IHBjaV9wbV9mcmVlemUoc3RydWN0IGRl
dmljZSAqCiAKIAlpZiAoIXBtKSB7CiAJCXBjaV9wbV9kZWZhdWx0X3N1c3BlbmQocGNpX2Rldik7
Ci0JCWlmICghcG1fcnVudGltZV9zdXNwZW5kZWQoZGV2KSkKLQkJCXBjaV9kZXYtPnN0YXRlX3Nh
dmVkID0gZmFsc2U7CiAJCXJldHVybiAwOwogCX0KIAo=
--0000000000000d84390661a85b3b--
