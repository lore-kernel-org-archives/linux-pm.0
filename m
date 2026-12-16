Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449637;
	b=Rvb3upmQkF/iIU2Md7VmWhTY9Q0fUXSpiadaysPO0AECz+MkqF58BSzWO46GpHiqO7MY
	 +KRzHynu5AUDzWUKJ9sCrS3axyCvC1Wcb2BEmcezLdY/Ea8YET13AzfmvALvOHKh4wzsN
	 ZzJRu7wfX7I52dPBH8a//RQ26g9BZvfZtXBDTHGqZtYSKhOZX9WCWMFzBuSni6x9jmzFY
	 ZF/fNCsmjeTYrlgpwNy7zdgr7Lpc3MOL4gR6ndjHGm2QhZLYDHRtyeIwM5G79uVzDxsqo
	 s7yM6THlqC0Yved6VVtnN0POcFoUqxutOQ3ursAJ2lLUMW2WX8A9iQ6aYYeHI5CbFyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449637;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=oVEqE0vPmbniQoUWDFbVf+Mso2JBiMcmjEIV9awFe0E=;
	b=NBEYJTSchDRZtLYsCZZ7IW2p54aMPKnPYJGZVzZnYJ4+ON4ZIF/KxcMeStkD1r+lq9ma
	 zc91mu6EO3u4Ta9aS0sAZA7wFQfvpGWj4vnXgEgUZKc6gwxWwH0R0utKRF/yPKdBWo3Yj
	 zbpZ9L8d76W1PC8UpvKem4hQXQtW/bTLbyZGPyIRC9GjXbhje/Wtd2MeJEWul4a18R0KT
	 3+eCw3llyn/NOgkkW2S4yjc91HHpXCQb2tu+ss01xWRtjBssxXcYoHETtHs/hXUIVi8qB
	 Ayqin84zKHrP9K1yb6SY5XohDv1tdQj95pGqx2EEJl19bc8V/RdWQJOhUXoXzjTI61A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIunTR7p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E930E606A320
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 19:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIunTR7p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABBB11F00936
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 19:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797449636;
	bh=oVEqE0vPmbniQoUWDFbVf+Mso2JBiMcmjEIV9awFe0E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KIunTR7p8bPDOdl5FBD/FeSTy151g73mJDCMnOm5JmKQ1nqpmrV8Wthsfyu9A5dpd
	 A9Js+g1wiiBqN1UQWnS+mNYnCG9VWdWvN/Ud3FC+nmz6mtfTkEtCuAN3vf8x0kJmkl
	 f/I+Q17ge8jTc3ZyWFOmiaYlTR5kyxDoqEwd8Uu4N16TsrK/JeSISDgMS2864C9DG2
	 ekxoRO+EkGi8gzNvDnTtx7ebJA7J7xp5wufoA0EVtTspCZwMC9fSEo/irLbsonmP0M
	 YdtGqSSClVTe6EYrtj5v7Lg/VgVcdEcbkn6Gkpi/3FQgERsn4DtGvyqp/16Ro8yWN+
	 /uKNYlenY/g+A==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so2193047e87.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 11:33:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF+NTn3LSZdU+NbJJQEYdPVROR9x+vfaCvpKo+lNz3Tng9V7JLrDVtD3jui6uPCXuMSnsxbSBjNqA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHYt3tvvjZOYDIjm77bWXmuhbI7s+tSaZTGKq0+U/1p+ha+YQ8Y
	dtJN0XuoNuITQrTYOuxpuZwJLOx2yS6uK7qhZb+o5oI9TrGeozU0j9S3I/AOKvTY510O6CpxkkR
	fMXmOaOvxgO5F6EQXt3eqvY3iM3DevTg=
X-Received: by 2002:a05:6512:31cf:b0:5c3:abc3:3048 with SMTP id
 2adb3069b0e04-5c54dd39908mr822008e87.40.1797449635156; Wed, 16 Dec 2026
 11:33:55 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJZ5v0htQdbmWBXgVsNeH3urtDsirtYVXxcn8CWxysz_0B+96Q@mail.gmail.com>
 <20261214035628.2306816-1-acaringi@redhat.com> <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
 <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
In-Reply-To: <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 16 Dec 2026 20:33:41 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iF6e+3--mLy7xhfYQW0280cr+G-1EVB3BHYBBdMQeUwg@mail.gmail.com>
X-Gm-Features: Aa3M54q-G0Ik1yzoyDkDc123vuoAwChObH0CrxSBxFkqcn6imWg71LXIf807jJA
Message-ID: <CAJZ5v0iF6e+3--mLy7xhfYQW0280cr+G-1EVB3BHYBBdMQeUwg@mail.gmail.com>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: Augusto Caringi <acaringi@redhat.com>
Cc: linux-acpi@vger.kernel.org, christian.poetzsch@kernkonzept.com, 
	mika.westerberg@linux.intel.com, sashal@kernel.org, linux-pm@vger.kernel.org, 
	linux-i2c@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev, Brian Norris <briannorris@chromium.org>
Content-Type: multipart/mixed; boundary="000000000000016e800662c55b8c"

--000000000000016e800662c55b8c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:48=E2=80=AFPM Rafael J. Wysocki (Intel)
<rafael@kernel.org> wrote:
>
> On Mon, Dec 14, 2026 at 1:56=E2=80=AFPM Rafael J. Wysocki (Intel)
> <rafael@kernel.org> wrote:
> >
> > On Mon, Dec 14, 2026 at 4:56=E2=80=AFAM Augusto Caringi <acaringi@redha=
t.com> wrote:
> > >
> > > On Mon, Dec 08, 2026, Rafael J. Wysocki wrote:
> > > > Can you please ask the reporter to simply revert 29f3bb41bb31 and r=
etest?
> > >
> > > Following up on the SYNA3602 touchpad regression (BZ#2592640):
> > >
> > > The revert of 29f3bb41bb31 did not fix the issue as you expected.
> > > Further testing identified the actual culprit:
> > >
> > >   bb77d679bdf6 PM: runtime: Update last_busy in rpm_resume() for acti=
ve devices
> > >                [ Upstream commit 55b2b8af704f ]
> > >
> > > A revert of this commit on 7.3.8 was tested by the reporter across
> > > 4 consecutive boots, with the touchpad working correctly every time a=
nd
> > > no "irq 27: nobody cared" events in any of the logs.
> > >
> > > Our analysis suggests the i2c_designware controller (LPSS I2C0) goes
> > > through a D3cold transition during initialization after this commit,
> > > at a point where i2c_dw_isr is already registered.
> >
> > So have you figured out why it did not happen before commit 55b2b8af704=
f?
> >
> > It is unclear to me why updating last_busy would cause an unwanted
> > suspend to occur.
> >
> > > The D3cold=E2=86=92D0 resume appears to generate a spurious interrupt=
 that the driver cannot
> > > handle,
> >
> > Which indicates a driver problem.
> >
> > > resulting in IRQ 27 being permanently disabled and the
> > > subsequent touchpad probe failing with -ETIMEDOUT. The 1000ms
> > > autosuspend delay set by the driver and the ~1 second gap observed
> > > between LPSS initialization and the "nobody cared" event in the boot
> > > logs are consistent with this theory.
>
> Is the i2c_designware controller a platform device or a PCI device?

I gather from the logs attached to
https://bugzilla.redhat.com/show_bug.cgi?id=3D2592640 that it is a
platform device.

In that case, the reason why it works without commit bb77d679bdf6 is
probably because dw_i2c_plat_probe() doesn't update last_busy (and the
driver never updates last_busy directly at all AFAICS).  Since
last_busy is zero and the device is active to start with, the
PM_RUNTIME_ACQUIRE() in i2c_dw_probe() doesn't cause an autosuspend
timer to be started and the device remains active till the first
transfer.

With that commit in place, PM_RUNTIME_ACQUIRE() itself updates
last_busy which allows an autosuspend timer to start, so the device
gets suspended and receives an interrupt while suspended.

If I'm not mistaken, the attached (untested) patch should make the
symptom go away.

The expectation in the driver seems to be that the device will not be
suspended if it was active to start with and last_busy was never
updated, but if user space flips power/control auto -> on -> auto in
the meantime, it will cause the device to suspend, so the expectation
has never been actually correct.

If the driver wants the device to never suspend before the first
transfer, it needs to ensure that explicitly.

--000000000000016e800662c55b8c
Content-Type: text/x-patch; charset="US-ASCII"; name="i2c-designware-probe.patch"
Content-Disposition: attachment; filename="i2c-designware-probe.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mxqitbxx0>
X-Attachment-Id: f_mxqitbxx0

LS0tCiBkcml2ZXJzL2kyYy9idXNzZXMvaTJjLWRlc2lnbndhcmUtY29tbW9uLmMgfCAgIDExICsr
KysrKystLS0tCiAxIGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygt
KQoKLS0tIGEvZHJpdmVycy9pMmMvYnVzc2VzL2kyYy1kZXNpZ253YXJlLWNvbW1vbi5jCisrKyBi
L2RyaXZlcnMvaTJjL2J1c3Nlcy9pMmMtZGVzaWdud2FyZS1jb21tb24uYwpAQCAtOTY4LDEwICs5
NjgsMTMgQEAgaW50IGkyY19kd19wcm9iZShzdHJ1Y3QgZHdfaTJjX2RldiAqZGV2KQogCSAqIHJl
Z2lzdGVyZWQgdG8gdGhlIGRldmljZSBjb3JlIGFuZCBpbW1lZGlhdGUgcmVzdW1lIGluIGNhc2Ug
YnVzIGhhcwogCSAqIHJlZ2lzdGVyZWQgSTJDIHNsYXZlcyB0aGF0IGRvIEkyQyB0cmFuc2ZlcnMg
aW4gdGhlaXIgcHJvYmUuCiAJICovCi0JUE1fUlVOVElNRV9BQ1FVSVJFKGRldi0+ZGV2LCBwbSk7
Ci0JcmV0ID0gUE1fUlVOVElNRV9BQ1FVSVJFX0VSUigmcG0pOwotCWlmIChyZXQpCi0JCXJldHVy
biByZXQ7CisJZ3VhcmQocG1fcnVudGltZV9ub3Jlc3VtZSkoZGV2LT5kZXYpOworCisJaWYgKHBt
X3J1bnRpbWVfc3RhdHVzX3N1c3BlbmRlZChkZXYtPmRldikpIHsKKwkJcmV0ID0gcG1fcnVudGlt
ZV9yZXN1bWUoZGV2LT5kZXYpOworCQlpZiAocmV0KQorCQkJcmV0dXJuIHJldDsKKwl9CiAKIAly
ZXR1cm4gaTJjX2FkZF9udW1iZXJlZF9hZGFwdGVyKGFkYXApOwogfQo=
--000000000000016e800662c55b8c--
