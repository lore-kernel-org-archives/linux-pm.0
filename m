Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072181;
	b=RpoS2l2typCDzHbMMoHyNgRPkpe09uvF+bF/M23024Rc+bM5lSldl1VOe4aL7RTwcJkH
	 mdOBaFjEPnjaTiyQKREdWcidY9FXkk1mzCjD8Vft+mTu2MVdJBl/NrRCsD2uoyuoV0SVN
	 j6hIlehVm4e3bbXmZ6H/sdfYMvFhDFRugxtaRziDupXXAwecDaj9pflukG7wCvdc/kCj0
	 Lzetw5rhX+u7AlWQtL3OTOGUjU6ItMEm1aZ1i5AYbKlEVFg21x/joSfgKXHqI96M+VAzc
	 5KIVIrSixAfKBvSBNf4YJHzRF4UDp7k9o5Hzztm/7sVxT+jWSRz+jvQ/oH0RnU5QPeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072181;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=2igNYg2RtN/5ACFtCkbVL4A0A+bIuDRHV69wP/+6jy4=;
	b=bihsO3Xe3YeY9QwTAgB2809fYoTIQ0rNLuW/ga5Hqd7p8ccSOGT2LBPcOHuCeORq5a3S
	 g2Kf0HzL1qf/V0/N6XbTcBecwy1/lVnAqAiw579zl+ZruMBfw2wXnRs4O30wtGeMLlp0U
	 wAqvTp/qk4X7zClK/Qn6crEq6ibokdRp56YKqhih/K+N9TwrvCfGjI69LU2RupuXLxPR1
	 LIPohR4vEptXIJ5QsTrdalETN3vL4S11D4C83Qj4JQM5vdm9+bYWCTNtSI+qyzgB0ptcq
	 BZ5LM/Sr1gDPdhlAHsoAPMBMQbjaHIpQUIFygt3k7npISVO3dqs6od/NDAO8Slsn3wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZX3o47Af;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E778606A320;
	Mon, 30 Nov 2026 20:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E778606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZX3o47Af
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A9F7D1595;
	Mon, 30 Nov 2026 12:56:09 -0800 (PST)
Received: from arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5C0D23F86F;
	Mon, 30 Nov 2026 12:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796072172; bh=qPuOMipffYv3Md3AoaM4RQyDdlS1WjCcNsOSijG3DHc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ZX3o47Af55hOKXjfu1FiT3UhJ6KB0oZwjQA8FiSi6lkjevWIwM1NWpcCRDPczKEOw
	 VxaqXz5a16H6hh5BNb7DxaBz5bvz0TvKTBHeLX0QkDTrKxnl3dB+uCsWbJ9hV3s5KV
	 BIrh9xLdtZI7ebewjpNjlQU5bc/u7IBFMcwcKamk=
Date: Mon, 30 Nov 2026 21:55:52 +0100
From: Beata Michalska <beata.michalska@arm.com>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: ojeda@kernel.org, dakr@kernel.org, gregkh@linuxfoundation.org,
	aliceryhl@google.com, boqun@kernel.org, gary@garyguo.net,
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
	tmgross@umich.edu, daniel.almeida@collabora.com,
	boris.brezillon@collabora.com, work@onurozkan.dev,
	samitolvanen@google.com, acourbot@nvidia.com,
	rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: Re: [PATCH v6 1/3] rust: add runtime PM support
Message-ID: <aw3i2IoyCuMvS8rO@arm.com>
References: <20261124113555.2480381-1-beata.michalska@arm.com>
 <20261124113555.2480381-2-beata.michalska@arm.com>
 <CAJZ5v0gBRi2HFuKhmBx+tqcsuuN91M-e6rrttaGt9-hWzWvSiA@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJZ5v0gBRi2HFuKhmBx+tqcsuuN91M-e6rrttaGt9-hWzWvSiA@mail.gmail.com>

On Fri, Nov 27, 2026 at 09:08:54PM +0100, Rafael J. Wysocki (Intel) wrote:
> On Tue, Nov 24, 2026 at 12:36 PM Beata Michalska
> <beata.michalska@arm.com> wrote:
> >
> > Add a Rust abstraction for Linux runtime PM, allowing Rust drivers to
> > register runtime PM callbacks and use scoped runtime PM requests while
> > retaining the behavior and guarantees of the underlying C PM core.
> 
> I need to understand what happens here, but unfortunately my general
> experience with Rust is quite limited (let alone Rust in the kernel).
> 
> > Runtime PM is managed through a registration object tied to the device
> > lifetime. The registration stores the callback payload and 'ensures'
> 
> What is the callback payload?
The PM payload represents the driver’s state associated with the device’s
current runtime PM state. It is stored separately from registration data
so suspend and resume callbacks can consume it and return a payload for
the new state. This makes the state-dependent ownership explicit
and provides the driver with a way to transfer resources or saved states,
while registration data remains available across both states. If the driver
has no state-dependent data to transfer,the payload can simply be a unit
type, ().

I will be updating the commit message to make it more elaborate.
> 
> > that the registration, its `PMContext`, and the payload do not outlive
> > the device. All that while `PMContext` holds a lifetime-annotated
> > device reference so that runtime PM requests are made only while
> > the device remains bound.
> 
> So the "do not outlive the device" part is not super-precise I think.
> They actually cannot outlive driver unbinding, can they?
Yes, will rephrase that to make it less ambiguous.
> 
> > Drivers define runtime PM callbacks through the `PMOps` trait. The
> > generated `dev_pm_ops` callbacks take the stored payload, pass
> > ownership to the corresponding Rust callback, and store the returned
> > payload for the next invocation. Each callback must return a valid
> > payload, regardless of whether the power transition succeeds or not.
> >
> > `PMContext` provides scoped helpers for common runtime PM operations:
> >
> > - `ResumeScope` resumes the device for the lifetime of the scope.
> > - `AwakeScope`  resumes the device and holds a runtime PM usage
> >                 reference.
> > - `RetainScope` increments the runtime PM usage count without
> >                 resuming the device.
> >
> > Each scope performs the corresponding inverse operation when dropped,
> > according to the selected driver-defined profile.
> 
> So `AwakeScope` and `RetainScope` are kind of similar to the
> pm_runtime_active and pm_runtime_noresume guards in C, if I understand
> this correctly.
> 
Yes, and while the `RetainScope` seems to be an exact match for
`pm_runtime_noresme` guard, the `AwakeScope` has different error handling and
release, which I should align.
> I'm not sure why `ResumeScope` is needed though, especially for
> autosuspending devices.
I might actually drop that one as `ResumeScope` has a very narrow use and
was introduced merely for completeness.

> 
> > The abstraction does not change the semantics of the C runtime PM API.
> > Asynchronous requests may only queue work, non-waiting requests may
> > fail instead of sleeping, and callbacks remain subject to the existing
> > driver core rules.
> 
> So it would be good to say something about how the above are supposed
> to be used.
Right, will elaborate on that one as well.
> 
> > Signed-off-by: Beata Michalska <beata.michalska@arm.com>
> > ---
> >  drivers/base/base.h             |    6 +
> >  rust/bindings/bindings_helper.h |    1 +
> >  rust/helpers/helpers.c          |    1 +
> >  rust/helpers/pm_runtime.c       |  101 +++
> >  rust/kernel/device.rs           |    1 +
> >  rust/kernel/device/pm.rs        | 1187 +++++++++++++++++++++++++++++++
> >  6 files changed, 1297 insertions(+)
> >  create mode 100644 rust/helpers/pm_runtime.c
> >  create mode 100644 rust/kernel/device/pm.rs
> >
> > diff --git a/drivers/base/base.h b/drivers/base/base.h
> > index 866b2beb6baa..bc91d873318f 100644
> > --- a/drivers/base/base.h
> > +++ b/drivers/base/base.h
> > @@ -105,6 +105,7 @@ struct driver_private {
> >   *                        dev_err_probe() for later retrieval via debugfs
> >   * @device: pointer back to the struct device that this structure is
> >   *         associated with.
> > + * @rust_private: private data used exclusively by the Rust driver core
> >   * @dead: This device is currently either in the process of or has been
> >   *       removed from the system. Any asynchronous events scheduled for this
> >   *       device should exit without taking any action.
> > @@ -121,6 +122,11 @@ struct device_private {
> >         const struct device_driver *async_driver;
> >         char *deferred_probe_reason;
> >         struct device *device;
> > +#ifdef CONFIG_RUST
> > +       struct {
> > +               void *pm_registration_data;
> > +       }rust;
> 
> This doesn't match the "rust_private" documented above (and a space
> seems to be missing).
Yes, already fixed for v7.
> 
> > +#endif
> >         u8 dead:1;
> >  };
> >  #define to_device_private_parent(obj)  \
> > diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
> > index 3791af0aadc7..a630213039d9 100644
> > --- a/rust/bindings/bindings_helper.h
> > +++ b/rust/bindings/bindings_helper.h
> > @@ -79,6 +79,7 @@
> >  #include <linux/pid_namespace.h>
> >  #include <linux/platform_device.h>
> >  #include <linux/pm_opp.h>
> > +#include <linux/pm_runtime.h>
> >  #include <linux/poll.h>
> >  #include <linux/property.h>
> >  #include <linux/pwm.h>
> > diff --git a/rust/helpers/helpers.c b/rust/helpers/helpers.c
> > index d62c7be1ca7b..2cfd0ee83ac1 100644
> > --- a/rust/helpers/helpers.c
> > +++ b/rust/helpers/helpers.c
> > @@ -83,6 +83,7 @@
> >  #include "pci.c"
> >  #include "pid_namespace.c"
> >  #include "platform.c"
> > +#include "pm_runtime.c"
> >  #include "poll.c"
> >  #include "processor.c"
> >  #include "property.c"
> > diff --git a/rust/helpers/pm_runtime.c b/rust/helpers/pm_runtime.c
> > new file mode 100644
> > index 000000000000..890cdc8d5c90
> > --- /dev/null
> > +++ b/rust/helpers/pm_runtime.c
> > @@ -0,0 +1,101 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +
> > +#include <linux/pm_runtime.h>
> > +
> > +__rust_helper
> > +void rust_helper_pm_runtime_get_noresume(struct device *dev)
> > +{
> > +       pm_runtime_get_noresume(dev);
> > +}
> > +
> > +__rust_helper
> > +void rust_helper_pm_runtime_put_noidle(struct device *dev)
> > +{
> > +       pm_runtime_put_noidle(dev);
> > +}
> > +
> > +__rust_helper
> > +void rust_helper_pm_runtime_mark_last_busy(struct device *dev)
> > +{
> > +       pm_runtime_mark_last_busy(dev);
> > +}
> > +
> > +__rust_helper
> > +bool rust_helper_pm_runtime_active(struct device *dev)
> > +{
> > +       return pm_runtime_active(dev);
> > +}
> > +
> > +__rust_helper
> > +bool rust_helper_pm_runtime_suspended(struct device *dev)
> > +{
> > +       return pm_runtime_suspended(dev);
> > +}
> > +
> > +__rust_helper
> > +void rust_helper_pm_suspend_ignore_children(struct device *dev, bool enable)
> > +{
> > +       pm_suspend_ignore_children(dev, enable);
> > +}
> > +
> > +__rust_helper
> > +int rust_helper_pm_runtime_set_active(struct device *dev)
> > +{
> > +       return pm_runtime_set_active(dev);
> > +}
> > +
> > +__rust_helper
> > +int rust_helper_pm_runtime_set_suspended(struct device *dev)
> > +{
> > +       return pm_runtime_set_suspended(dev);
> > +}
> > +
> > +__rust_helper
> > +bool rust_helper_pm_runtime_enabled(struct device *dev)
> > +{
> > +       return pm_runtime_enabled(dev);
> > +}
> > +
> > +__rust_helper
> > +bool rust_helper_pm_runtime_is_irq_safe(struct device *dev)
> > +{
> > +       return pm_runtime_is_irq_safe(dev);
> > +}
> > +
> > +#ifndef CONFIG_PM
> > +__rust_helper
> > +int rust_helper___pm_runtime_resume(struct device *dev, int rpmflags)
> > +{
> > +       return __pm_runtime_resume(dev, rpmflags);
> > +}
> > +
> > +__rust_helper
> > +int rust_helper___pm_runtime_idle(struct device *dev, int rpmflags)
> > +{
> > +       return __pm_runtime_idle(dev, rpmflags);
> > +}
> > +
> > +__rust_helper
> > +int rust_helper___pm_runtime_suspend(struct device *dev, int rpmflags)
> > +{
> > +       return __pm_runtime_suspend(dev, rpmflags);
> > +}
> > +
> > +__rust_helper
> > +int rust_helper_pm_runtime_get_if_active(struct device *dev)
> > +{
> > +       return pm_runtime_get_if_active(dev);
> > +}
> > +
> > +__rust_helper void rust_helper_pm_runtime_enable(struct device *dev) {}
> > +__rust_helper void rust_helper___pm_runtime_disable(struct device *dev, bool c) {}
> > +__rust_helper void rust_helper_pm_runtime_barrier(struct device *dev) {}
> > +__rust_helper void rust_helper_pm_runtime_no_callbacks(struct device *dev) {}
> > +__rust_helper void rust_helper_pm_runtime_irq_safe(struct device *dev) {}
> > +__rust_helper
> > +void rust_helper___pm_runtime_use_autosuspend(struct device *dev, bool use)
> > +{}
> > +__rust_helper
> > +void rust_helper_pm_runtime_set_autosuspend_delay(struct device *dev, int delay)
> > +{}
> 
> How do these empty __rust_helper functions work?  Or what are they for
> (if that is a better question)?
Those empty helpers are the Rust-collable version of the CONFIG_PM=n stubs:
those are static inline no-ops, which cannot be used by Rust bindings directly.
This allows the Rust code to use the same `bindings::pm_runtime_xxx` calls in
either PM configs.
> 
> > +#endif /* CONFIG_PM */
> > diff --git a/rust/kernel/device.rs b/rust/kernel/device.rs
> > index 2291d85b6849..7edcc6941deb 100644
> > --- a/rust/kernel/device.rs
> > +++ b/rust/kernel/device.rs
> > @@ -19,6 +19,7 @@
> >      ptr, //
> >  };
> >
> > +pub mod pm;
> >  pub mod property;
> >
> >  /// The core representation of a device in the kernel's driver model.
> > diff --git a/rust/kernel/device/pm.rs b/rust/kernel/device/pm.rs
> > new file mode 100644
> > index 000000000000..9abf5efe48fe
> > --- /dev/null
> > +++ b/rust/kernel/device/pm.rs
> > @@ -0,0 +1,1187 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +
> > +//! Rust Runtime Power Management abstraction.
> > +//!
> > +//! C header: [`include/linux/pm_runtime.h`](srctree/include/linux/pm_runtime.h)
> > +
> > +use crate::{
> > +    bindings,
> > +    bits::bit_u32,
> > +    device::{
> > +        Device,
> > +        Bound,
> > +        Core,
> > +        AsBusDevice, //
> > +    },
> > +    driver,
> > +    error::{
> > +        to_result,
> > +        VTABLE_DEFAULT_ERROR, //
> > +    },
> > +    prelude::*,
> > +    sync::atomic::{
> > +        ordering,
> > +        Atomic,
> > +        AtomicFlag,
> > +        AtomicType, //
> > +    },
> > +    sync::Srcu,
> > +    sync::srcu::new_srcu, //
> > +};
> > +
> > +use core::{
> > +    cell::UnsafeCell,
> > +    marker::PhantomData,
> > +    mem::ManuallyDrop,
> > +    ptr::NonNull, //
> > +};
> > +
> > +kernel::impl_flags! {
> > +    /// Runtime Power Management modes that determine how a particular PM
> > +    /// transition is to be carried out.
> > +    /// Corresponds to C Runtime PM flag argument bits:
> > +    /// - `RPM_ASYNC`
> > +    /// - `RPM_NOWAIT`
> > +    /// - `RPM_GET_PUT`
> > +    /// - `RPM_AUTO`
> 
> Why do you need these flags at the Rust level?  The API users are not
> supposed to pass them directly.
That's actually an implementation convenience, so that Rust code can use
directly bindable functions, as many of the C helpers are inline wrappers.
Those are, in a way, exposed in a form of `PMProfile`, but that's also sort of
convenience. I may drop the `PMProfile` if you believe it should not be exposed
like that (or at all).
> 
> > +    /// Synchronous mode is represented as `Mode::empty()`,
> > +    /// which is the default mode.
> > +    #[derive(Clone, Copy, PartialEq, Eq, Default, Debug)]
> > +    pub struct Mode(u32);
> > +
> > +    /// Single RPM mode
> > +    #[derive(Clone, Copy, PartialEq, Eq, Debug)]
> > +    pub enum ModeFlag {
> > +        /// Allow asynchronous PM operations.
> > +        Async = bindings::RPM_ASYNC,
> > +        /// Do not wait for any pending requests to finish.
> > +        Nowait = bindings::RPM_NOWAIT,
> > +        /// Acquire a runtime-PM usage reference.
> > +        Acquire = bindings::RPM_GET_PUT,
> > +        /// Use autosuspend.
> > +        Auto = bindings::RPM_AUTO,
> > +        /// Additional mode for devices supporting idle states.
> 
> What do you mean by "supporting idle states"?
That is a bit unfortunate phrasing - the reasoning for introducing the flag was
to determine whether the driver exposes the `runtime_idle` callback.
That said, it might be better to rely on `pm_runtime_idle` instead of
distinguishing between that one and `pm_runtime_suspend`.
> 
> > +        /// No counterpart.
> > +        Idle = bit_u32(16),
> > +    }
> > +}
> > +
> > +impl From<Mode> for c_int {
> > +    #[inline]
> > +    fn from(mode: Mode) -> c_int {
> > +        mode.0 as c_int
> > +    }
> > +}
> 
> Well, you need to tell me what the above means and does.
It simply tells Rust how to convert a Mode into the C int type: Rust needs
explicit conversion, so it's either that, which allows using `mode.into()`,
or and explicit cast.
> 
> > +
> > +/// Device's runtime power management status
> > +#[derive(Copy,Clone)]
> > +#[repr(i32)]
> > +pub enum RuntimePMState {
> > +    /// The device is expected to be runtime active and in its normal operating state
> > +    Active = bindings::rpm_status_RPM_ACTIVE,
> > +    /// The device is expected to be suspended, unavailable for normal operations
> > +    Suspended = bindings::rpm_status_RPM_SUSPENDED,
> > +}
> > +
> > +/// Device's scoped runtime-resumed state
> > +pub struct Scope<'a, Tag> {
> > +    dev: &'a Device<Bound>,
> > +    mode: Mode,
> > +    _tag: PhantomData<Tag>,
> > +}
> 
> And same here.
The `Scope<'a, Tag>` is the shared storage behind the three runtime PM guards.
It borrows a device that is guaranteed by the `Bound` context to remain bound
for the reference's lifetime, so that the scope cannot outlive the borrow.
The mode represents the options used by the guard's entry and release
operations, such as synchronous versus asynchronous handling and idle versus
direct suspend.
`Tag` and `PhantomData<Tag>` distinguish `Scope<Resume>`, `Scope<Awake>`,
and `Scope<Retain>` at compile time without storing a `Tag` value.


> 
> > +
> > +/// Device resumed without incrementing the device's usage count
> > +struct Resume;
> > +/// Device resumed with the device's usage count being incremented
> > +struct Awake;
> > +/// Device with increased usage reference count
> > +struct Retain;
> > +
> > +/// Resumes the device without acquiring the usage reference.
> > +/// Note: This does not guarantee the device will be kept active
> > +/// for the lifetime of the scope due to potential pending/incoming
> > +/// suspend requests.
> > +/// Successfully obtaining the scope guard does not guarantee the device
> > +/// has been resumed: subject to the requested mode:
> > +/// `ModeFlag::Async` and `ModeFlag::Nowait`
> 
> RPM_NOWAIT is strictly internal, it should not be used outside
> drivers/base/power/runtime.c.
Noted: will remove that one.
> 
> > +///
> > +/// On drop:
> > +/// - If `ModeFlag::Idle`, calls `__pm_runtime_idle()`:
> > +///   triggers idle notification before attempting to suspend
> > +/// - If `ModeFlag::Auto`, marks last busy then calls `__pm_runtime_suspend()`.
> > +/// - Otherwise calls `__pm_runtime_suspend()`.
> 
> First, why do you need to refer to the __pm_runtime_*() functions at
> all?  There are wrappers around them defined already, what would be
> wrong with using them?
This is again inline wrappers vs Rust bindings.
> 
> Second, I'd recommend using pm_runtime_put() always unless you want to
> bypass the autosuspend delay, in which case you can use
> pm_runtime_put_sync_suspend() (with no async variant), especially
> after very recent runtime PM core changes:
> 
> https://web.git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git/commit/?h=linux-next&id=26236a3e8803f7e1ace104020d7f006edb220116
> https://lore.kernel.org/linux-pm/4779892.LvFx2qVVIh@rafael.j.wysocki/
> 
> With the `ResumeScope` thing you can use pm_request_idle() most of the
> time and pm_runtime_suspend() if you want to bypass the autosuspend
> delay (but I'm still kind of unsure why you need that).
>
OK, let me try to rework the guards.
> > +///
> > +/// The guard must be dropped from a context matching the requested transition
> > +/// mode: sync vs async.
> > +#[must_use = "dropping this guard issues the matching runtime PM release request"]
> > +pub struct ResumeScope<'a>(Scope<'a, Resume>);
> 
> Do I remember correctly that this defines a struct type based on Scope
> and with the lifetime of 'a?
Yes, it defines tuple struct with one unnamed, private field:
a `Scope` tagged with the `Resume` marker, and `'a `ties it to the borrowed
device’s lifetime.
> 
> > +
> > +/// Acquires a runtime-PM usage reference and keeps the device powered.
> > +/// Successfully obtaining the scope guard does not guarantee the device
> > +/// has been resumed: subject to the requested mode:
> > +/// `ModeFlag::Async` and `ModeFlag::Nowait`.
> > +///
> > +/// Requires `ModeFlag::Acquire`.
> > +/// Drop behavior matches `ResumeScope`.
> > +///
> > +/// The guard must be dropped from a context matching the requested transition
> > +/// mode: sync vs async.
> > +#[must_use = "dropping this guard releases its runtime PM hold"]
> > +pub struct AwakeScope<'a>(Scope<'a, Awake>);
> > +
> > +/// Prevents the device from getting suspended by holding the usage reference
> > +/// count.
> > +///
> > +/// On drop, calls `pm_runtime_put_noidle()`.
> > +#[must_use = "dropping this guard releases its runtime PM hold"]
> > +pub struct RetainScope<'a>(Scope<'a, Retain>);
> > +
> > +impl<'a> ResumeScope<'a> {
> > +    fn new(dev: &'a Device<Bound>, mode: Mode) -> Result<Self> {
> > +        if mode.contains(ModeFlag::Acquire) {
> > +            // ModeFlag::Acquire is intended to be used with Awake scope
> > +            // Avoid mixing the modes.
> > +            return Err(EINVAL);
> > +        }
> > +
> > +        // ModeFlag::Idle is internal so strip it off before passing further
> > +        match Request::resume(dev, mode & !ModeFlag::Idle) {
> > +            Ok(()) => {}
> > +            //  if ModeFlag::Async is set, -EINPROGRESS signals ongoing resume,
> > +            //  with ModeFlag::Nowait -> ongoing suspend with delayed resume
> > +            //  being queued
> > +            Err(e) if e == EINPROGRESS && mode.contains_any(ModeFlag::Async| ModeFlag::Nowait) => {}
> > +            Err(e) => return Err(e),
> > +        }
> > +
> > +        Ok(Self(Scope::<Resume> {
> > +                dev,
> > +                mode,
> > +                _tag: PhantomData,
> > +        }))
> > +    }
> > +
> > +    fn release_inner(&self) -> Result {
> > +        if !cfg!(CONFIG_PM) {
> > +            return Ok(())
> > +        }
> > +
> > +        let mode = self.0.mode;
> > +        let scope_mode = mode & !ModeFlag::Idle;
> > +
> > +        if mode.contains(ModeFlag::Auto) {
> > +            Request::mark_last_busy(self.0.dev);
> 
> This may not be necessary after the core changes mentioned above.
Indeed.
> 
> > +        }
> > +
> > +        match self.0.mode {
> > +            mode if mode.contains(ModeFlag::Idle) => Request::idle(self.0.dev, scope_mode),
> > +            _ => Request::suspend(self.0.dev, scope_mode),
> > +        }
> > +    }
> > +
> > +    /// Explicitly release the scope
> > +    ///
> > +    /// This should be used in favor of regular drop when error handling is
> > +    /// required.
> > +    pub fn release(self) -> Result {
> > +        let result = self.release_inner();
> > +        core::mem::forget(self);
> > +        result
> > +    }
> > +}
> > +
> > +impl<'a> Drop for ResumeScope<'a> {
> > +    fn drop(&mut self) {
> > +        let _ = self.release_inner();
> > +    }
> > +}
> > +
> > +impl<'a> AwakeScope<'a> {
> > +    fn new(dev: &'a Device<Bound>, mode: Mode) -> Result<Self> {
> > +        if !mode.contains(ModeFlag::Acquire) {
> > +            return Err(EINVAL);
> > +        }
> > +        // ModeFlag::Idle is internal so strip it off before passing further
> > +        match Request::resume(dev, mode & !ModeFlag::Idle) {
> > +            Ok(()) => {}
> > +            // For async/nowait requests, `EINPROGRESS` means the resume is
> > +            // either in flight or pending.
> > +            Err(e) if e == EINPROGRESS && mode.contains_any(ModeFlag::Async | ModeFlag::Nowait) => {}
> > +            Err(e) => {
> > +                Request::put_noidle(dev);
> > +                return Err(e);
> > +            }
> > +        }
> > +
> > +        Ok(Self(Scope::<Awake> {
> > +            dev,
> > +            mode,
> > +            _tag: PhantomData,
> > +        }))
> > +    }
> > +
> > +    fn release_inner(&self) -> Result {
> > +        if !cfg!(CONFIG_PM) {
> > +            return Ok(())
> > +        }
> > +
> > +        let mode = self.0.mode;
> > +        let scope_mode = mode & !ModeFlag::Idle;
> > +
> > +        if mode.contains(ModeFlag::Auto) {
> > +            Request::mark_last_busy(self.0.dev);
> > +        }
> > +
> > +        match self.0.mode {
> > +            mode if mode.contains(ModeFlag::Idle) => Request::idle(self.0.dev, scope_mode),
> > +            _ => Request::suspend(self.0.dev, scope_mode),
> > +        }
> > +    }
> > +
> > +    /// Explicitly release the scope
> > +    ///
> > +    /// This should be used in favor of regular drop when error handling is
> > +    /// required.
> > +    pub fn release(self) -> Result {
> > +        let result = self.release_inner();
> > +        core::mem::forget(self);
> > +        result
> > +    }
> > +}
> > +
> > +impl<'a> Drop for AwakeScope<'a> {
> > +    fn drop(&mut self) {
> > +        let _ = self.release_inner();
> > +    }
> > +}
> > +
> > +impl<'a> RetainScope<'a> {
> > +    fn new(dev: &'a Device<Bound>) -> Result<Self> {
> > +        Request::get_noresume(dev);
> > +        Ok(Self(Scope::<Retain> {
> > +            dev,
> > +            mode: Mode::empty(),
> > +            _tag: PhantomData,
> > +        }))
> > +    }
> > +
> > +    fn try_new(dev: &'a Device<Bound>) -> Result<Self> {
> > +        Request::get_if_active(dev)?;
> > +        Ok(Self(Scope::<Retain> {
> > +            dev,
> > +            mode: Mode(u32::from(Mode::empty())),
> > +            _tag: PhantomData,
> > +        }))
> > +    }
> > +
> > +    fn release_inner(&self) {
> > +        Request::put_noidle(self.0.dev);
> > +    }
> > +
> > +    /// Explicitly release the scope
> > +    ///
> > +    /// This should be used in favor of regular drop when error handling is
> > +    /// required.
> > +    pub fn release(self) -> Result {
> > +        self.release_inner();
> > +        core::mem::forget(self);
> > +        Ok(())
> > +    }
> > +}
> > +
> > +impl<'a> Drop for RetainScope<'a> {
> > +    fn drop(&mut self) {
> > +        self.release_inner();
> > +    }
> > +}
> > +
> > +/// Private entry points to the C runtime PM API.
> > +///
> > +/// Provides a centralized location for both, the C calls themsleves,
> > +/// as well as for their safety requirements.
> > +///
> > +/// # Safety
> > +///
> > +/// Each method takes `&Device<Bound>`. `Device` guarantees that `as_raw()`
> > +/// points to a valid `struct device` during the call. `Bound` guarantees that
> > +/// the driver remains attached while the PM core may invoke callbacks using
> > +/// driver-owned data. For requests completed later, [`Registration`] keeps
> > +/// callback data alive and drains pending callbacks before dropping it.
> > +struct Request;
> > +
> > +impl Request {
> > +    #[inline]
> > +    fn active(dev: &Device<Bound>) -> bool {
> > +        // SAFETY: `dev` satisfies safety requirements documented on `Request`.
> > +        unsafe { bindings::pm_runtime_active(dev.as_raw()) }
> > +    }
> > +
> > +    #[inline]
> > +    fn suspended(dev: &Device<Bound>) -> bool {
> > +        // SAFETY: `dev` satisfies safety requirements documented on `Request`.
> > +        unsafe { bindings::pm_runtime_suspended(dev.as_raw()) }
> > +    }
> > +
> > +    #[inline]
> > +    fn resume(dev: &Device<Bound>, mode: Mode) -> Result {
> > +        // SAFETY: `dev` satisfies safety requirements documented on `Request`.
> > +        to_result(unsafe { bindings::__pm_runtime_resume(dev.as_raw(), mode.into()) })
> > +    }
> > +
> > +    #[inline]
> > +    fn suspend(dev: &Device<Bound>, mode: Mode) -> Result {
> > +        // SAFETY: `dev` satisfies safety requirements documented on `Request`.
> > +        to_result(unsafe { bindings::__pm_runtime_suspend(dev.as_raw(), mode.into()) })
> > +    }
> > +
> > +    #[inline]
> > +    fn get_noresume(dev: &Device<Bound>) {
> > +        // SAFETY: `dev` satisfies safety requirements documented on `Request`.
> > +        unsafe { bindings::pm_runtime_get_noresume(dev.as_raw()) };
> > +    }
> > +
> > +    #[inline]
> > +    fn get_if_active(dev: &Device<Bound>) -> Result {
> > +        // SAFETY: `dev` satisfies safety requirements documented on `Request`.
> > +        match unsafe { bindings::pm_runtime_get_if_active(dev.as_raw()) } {
> > +            ret if ret < 0 => Err(Error::from_errno(ret)),
> > +            0 => Err(EAGAIN),
> > +            _ => Ok(()),
> > +        }
> > +    }
> > +
> > +    #[inline]
> > +    fn idle(dev: &Device<Bound>, mode: Mode) -> Result {
> > +        // SAFETY: `dev` satisfies safety requirements documented on `Request`.
> > +        to_result(unsafe { bindings::__pm_runtime_idle(dev.as_raw(), mode.into()) })
> > +    }
> > +
> > +    #[inline]
> > +    fn put_noidle(dev: &Device<Bound>) {
> > +        // SAFETY: `dev` satisfies safety requirements documented on `Request`.
> > +        unsafe { bindings::pm_runtime_put_noidle(dev.as_raw()) };
> > +    }
> > +
> > +    #[inline]
> > +    fn mark_active(dev: &Device<Bound>) -> Result {
> > +        to_result(
> > +            // SAFETY: `dev` satisfies safety requirements documented on `Request`.
> > +            unsafe { bindings::pm_runtime_set_active(dev.as_raw()) },
> > +        )
> > +    }
> > +
> > +    #[inline]
> > +    fn mark_suspended(dev: &Device<Bound>) -> Result {
> > +        to_result(
> > +            // SAFETY: `dev` satisfies safety requirements documented on `Request`.
> > +            unsafe { bindings::pm_runtime_set_suspended(dev.as_raw()) },
> > +        )
> > +    }
> > +
> > +    #[inline]
> > +    fn mark_last_busy(dev: &Device<Bound>) {
> > +        // SAFETY: `dev` satisfies safety requirements documented on `Request`.
> > +        unsafe {
> > +            bindings::pm_runtime_mark_last_busy(dev.as_raw());
> > +        }
> > +    }
> > +
> > +    #[inline]
> > +    fn runtime_enable(dev: &Device<Bound>) {
> > +        // SAFETY: `dev` satisfies safety requirements documented on `Request`.
> > +        unsafe { bindings::pm_runtime_enable(dev.as_raw()) }
> > +    }
> > +
> > +    #[inline]
> > +    fn runtime_disable(dev: &Device<Bound>) {
> > +        // SAFETY: `dev` satisfies safety requirements documented on `Request`.
> > +        unsafe { bindings::__pm_runtime_disable(dev.as_raw(), true) };
> > +    }
> > +
> > +    #[inline]
> > +    fn barrier(dev: &Device<Bound>) {
> > +        // SAFETY: `dev` satisfies safety requirements documented on `Request`.
> > +        unsafe {
> > +            bindings::pm_runtime_barrier(dev.as_raw());
> > +        }
> > +    }
> > +}
> > +
> 
> I think I know what's going on above this point (except for the places
> where I said I needed help), but the part below escapes me, more or
> less.
> 
> Which is unfortunate because I need to understand it so I can tell you
> whether or not it all makes sense IMV.
> 
> So how can we get there?  I'm not sure.

Danilo was kind enough to provide an exhaustive explanation already.
If there are things that still need a bit of clarification - do let me know.

---
BR
Beata
> 
> > +/// Common runtime PM callback entry point.
> > +///
> > +/// Invokes a runtime PM callback with its registration data and current payload.
> > +///
> > +/// # Safety
> > +///
> > +/// The generated extern "C" callbacks call into this helper with the raw
> > +/// `struct device *` provided by the PM core. As such, it is guaranteed that
> > +/// the `struct device` remains valid throughout the calls.
> > +#[cfg(CONFIG_PM)]
> > +unsafe fn with_registration_data<T, F>(dev: *mut bindings::device, cb: F) -> Result
> > +where
> > +    T: PMOps,
> > +    F: for <'a>FnOnce(
> > +        &'a <T as PMOps>::DeviceType,
> > +        &'a <T as PMOps>::RegistrationData<'a>,
> > +        RuntimeStatePayload<T::ActivePayload<'a>, T::SuspendedPayload<'a>>
> > +     ) -> PMCallbackResult<RuntimeStatePayload<T::ActivePayload<'a>, T::SuspendedPayload<'a>>,
> > +                           RuntimeStatePayload<T::ActivePayload<'a>, T::SuspendedPayload<'a>>>,
> > +{
> > +    // SAFETY: `dev` is provided by the PM core and remains valid
> > +    // for the duration of the callback.
> > +    let dev: &Device = unsafe { Device::from_raw(dev) };
> > +    // SAFETY: The runtime PM callback can only be triggered for a bound device.
> > +    let dev: &Device<Bound> =  unsafe { dev.as_bound() };
> > +    let pm_dev: &T::DeviceType =
> > +        // SAFETY: The generated `dev_pm_ops` for `T` is installed on devices whose
> > +        // bus-specific type is `T::DeviceType`. Therefore the base `Device<Bound>`
> > +        // passed by the PM core is embedded in a valid `T::DeviceType`; the
> > +        // `AsBusDevice` implementation supplies the correct offset for this cast.
> > +        unsafe { T::DeviceType::from_device(dev) };
> > +    // SAFETY:  The `RegistrationData` must have been successfully installed
> > +    // for a device and it is guaranteed that it reamins valid at least until
> > +    // the last PM callback finishes.
> > +    let ptr = unsafe { (*(*dev.as_raw()).p).rust.pm_registration_data };
> > +    // SAFETY: `Registration::new` stores a pointer to its initialized, pinned
> > +    // `RegistrationData<T>` before enabling runtime PM. These callbacks
> > +    // belong to the same `T`. Registration teardown disables runtime PM and
> > +    // drains callbacks before clearing the pointer and dropping the data, so
> > +    // it remains valid for this callback
> > +    let reg_data = unsafe { &*ptr.cast::<RegistrationData<'_, T>>() };
> > +
> > +    let _guard = reg_data.payload.acquire()?;
> > +    // SAFETY: This callback alone acquired `in_flight`; it has exclusive
> > +    // access to the payload slot until `_guard` is dropped.
> > +    let slot = unsafe { &mut *reg_data.payload.inner.get() };
> > +    // SAFETY: `_guard` gives this callback exclusive access to `slot`, which
> > +    // contains an initialized payload. Both callback outcomes provide a payload
> > +    // that is written back into `slot` before `_guard` is released.
> > +    let payload = unsafe { ManuallyDrop::take(slot) };
> > +
> > +    let (next, result) = match cb(pm_dev, &reg_data.data, payload) {
> > +                Ok(next) => (next, Ok(())),
> > +                Err((current, err)) => (current, Err(err)),
> > +    };
> > +
> > +    *slot = ManuallyDrop::new(next);
> > +    result
> > +}
> > +
> > +/// Runtime resume PM callback.
> > +///
> > +/// # Safety
> > +///
> > +/// `dev` is a valid `struct device *` supplied by the PM core for a device
> > +/// whose runtime PM callbacks and PM registration data were both created
> > +/// for `T`.
> > +#[cfg(CONFIG_PM)]
> > +unsafe extern "C" fn runtime_resume_callback<T>(dev: *mut bindings::device) -> c_int
> > +where
> > +    T: PMOps,
> > +{
> > +    // SAFETY: The callback's safety contract guarantees that `dev` remains
> > +    // valid for this call and has PM registration data created for `T`.
> > +    // These are the preconditions of `with_registration_data`.
> > +    unsafe {
> > +        with_registration_data::<T, _>(dev,
> > +            |pm_dev, data, payload| {
> > +                match payload {
> > +                    RuntimeStatePayload::Suspended(payload_data) => {
> > +                        T::runtime_resume(pm_dev, data, payload_data)
> > +                            .map(RuntimeStatePayload::Active)
> > +                            .map_err(|(prev, err)| (RuntimeStatePayload::Suspended(prev), err))
> > +                    },
> > +                    other => Err((other, EINVAL)),
> > +                }
> > +        })
> > +        .map(|()| 0)
> > +        .unwrap_or_else(|e| e.to_errno())
> > +    }
> > +}
> > +/// Runtime suspend PM callback.
> > +///
> > +/// # Safety
> > +///
> > +/// `dev` is a valid `struct device *` supplied by the PM core for a device
> > +/// whose runtime PM callbacks and PM registration data were both created
> > +/// for `T`.
> > +#[cfg(CONFIG_PM)]
> > +unsafe extern "C" fn runtime_suspend_callback<T>(dev: *mut bindings::device) -> c_int
> > +where
> > +    T: PMOps,
> > +{
> > +    // SAFETY: The callback's safety contract guarantees that `dev` remains
> > +    // valid for this call and has PM registration data created for `T`.
> > +    // These are the preconditions of `with_registration_data`.
> > +    unsafe {
> > +        with_registration_data::<T, _>(dev,
> > +            |pm_dev, data, payload| {
> > +                match payload {
> > +                    RuntimeStatePayload::Active(payload_data) => {
> > +                        T::runtime_suspend(pm_dev, data, payload_data)
> > +                            .map(RuntimeStatePayload::Suspended)
> > +                            .map_err(|(prev, err)| (RuntimeStatePayload::Active(prev), err))
> > +                    },
> > +                    other => Err((other, EINVAL)),
> > +                }
> > +        })
> > +        .map(|()| 0)
> > +        .unwrap_or_else(|e| e.to_errno())
> > +    }
> > +}
> > +
> > +/// Default empty Runtime PM ops
> > +pub const PMOPS_NONE: bindings::dev_pm_ops =
> > +    // SAFETY:
> > +    // bindings::dev_pm_ops is #[repr(C)], implements Default
> > +    // and the struct itself is all nullable function pointers.
> > +    // There is no padding and all zero bit-pattern is valid
> > +    //
> > +    unsafe { core::mem::MaybeUninit::<bindings::dev_pm_ops>::zeroed().assume_init() };
> > +
> > +/// Typed reference to a driver's runtime PM ops.
> > +///
> > +/// Instances of this type are generated from static [`Ops`]
> > +/// and are used by bus registration code to install the matching
> > +/// C `dev_pm_ops` pointer into the driver object.
> > +/// The `A` parameter identifies the bus adapter that is allowed
> > +/// to install the table.
> > +pub struct AdapterOpsRef<'a, A> {
> > +    #[cfg_attr(not(CONFIG_PM), allow(unused))]
> > +    ops: &'a bindings::dev_pm_ops,
> > +    _p: PhantomData<fn() -> *const A>,
> > +}
> > +
> > +/// Conveniance type alias
> > +pub type OpsRef<T> = AdapterOpsRef<'static, <T as PMOps>::Adapter>;
> > +
> > +// SAFETY: `AdapterOpsRef` only contains a shared reference to an immutable
> > +// `dev_pm_ops` table and a type marker. Sharing it between threads cannot
> > +// introduce mutation or aliasing of Rust-owned state.
> > +unsafe impl<A> Sync for AdapterOpsRef<'_, A> {}
> > +
> > +impl<A> AdapterOpsRef<'_, A> {
> > +    #[cfg_attr(not(CONFIG_PM), allow(unused))]
> > +    #[inline]
> > +    pub(crate) const fn as_raw(&self) -> *const bindings::dev_pm_ops {
> > +        self.ops
> > +    }
> > +}
> > +
> > +/// Runtime PM ops for a driver.
> > +///
> > +/// Intended to be constructed by bus-specific helpers, allowing
> > +/// the bus to ensure that the callback device type matches the device
> > +/// supplied by the C driver core.
> > +pub struct Ops<T: PMOps> {
> > +    raw: bindings::dev_pm_ops,
> > +    _p: PhantomData<fn() -> T>,
> > +}
> > +
> > +impl<T: PMOps> Ops<T> {
> > +    /// Creates a typed runtime PM ops.
> > +    ///
> > +    /// # Safety
> > +    ///
> > +    /// The caller must guarantee that `T::Adapter` is the bus adapter that
> > +    /// will install this ops into the C driver object for `T`, and
> > +    /// that `T::DeviceType` is the bus device type corresponding to
> > +    /// that adapter. Safe bus-specific constructors should wrap this
> > +    /// function with those bounds.
> > +    pub(crate) const unsafe fn new_unchecked(raw: bindings::dev_pm_ops) -> Self {
> > +        const_assert!(
> > +            T::HAS_RUNTIME_RESUME == T::HAS_RUNTIME_SUSPEND,
> > +            "runtime suspend and resume callbacks should be implemented together"
> > +        );
> > +        Self {
> > +            raw,
> > +            _p: PhantomData,
> > +        }
> > +    }
> > +
> > +    /// Provides a typed reference to this runtime PM ops
> > +    ///
> > +    /// Bus registration code uses the returned value to install
> > +    /// the ops into the corresponding C driver object.
> > +    /// The returned reference is tied to `T::Adapter`.
> > +    pub const fn pm_ops(&'static self) -> OpsRef<T> {
> > +        AdapterOpsRef {
> > +            ops: &self.raw,
> > +            _p: PhantomData,
> > +        }
> > +    }
> > +
> > +    /// Returns the raw C runtime PM operations table.
> > +    #[inline]
> > +    pub const fn as_raw(&'static self) -> *const bindings::dev_pm_ops {
> > +        &self.raw
> > +    }
> > +}
> > +
> > +/// Result type returned by runtime PM callbacks.
> > +pub type PMCallbackResult<New, Current> = Result<New, (Current, Error)>;
> > +
> > +/// Runtime PM callbacks implemented by a driver.
> > +///
> > +/// Defines the [`PMOps`] trait and its corresponding [`bindings::dev_pm_ops`].
> > +///
> > +/// The Adapter associated type identifies the bus adapter that installs
> > +/// the generated PM ops.
> > +/// Implementations should normally be enabled through a
> > +/// bus-specific constructor for [`Ops`], which constrains
> > +/// [`Self::DeviceType`] to the correct bound device type for that bus.
> > +#[vtable]
> > +pub trait PMOps: Sized {
> > +    /// The bus adapter that installs the generated PM ops.
> > +    type Adapter: driver::DriverLayout + 'static;
> > +
> > +    /// Type of the bound bus device passed to runtime PM callbacks.
> > +    type DeviceType: AsBusDevice<Bound>;
> > +
> > +    /// Data associated with the `Registration`, tied to its lifetime.
> > +    type RegistrationData<'a>: Send + Sync + 'a;
> > +
> > +    /// Driver's specific data associated with suspended PM device state
> > +    type SuspendedPayload<'a>: Send + 'a;
> > +    /// Driver's specific data associated with active PM device states
> > +    type ActivePayload<'a>: Send + 'a;
> > +
> > +    /// Runtime resume callback.
> > +    fn runtime_resume<'a>(
> > +        _dev: &'a Self::DeviceType,
> > +        _reg_data: &'a Self::RegistrationData<'a>,
> > +        _payload: Self::SuspendedPayload<'a>,
> > +    ) -> PMCallbackResult<Self::ActivePayload<'a>, Self::SuspendedPayload<'a>> {
> > +        build_error!(VTABLE_DEFAULT_ERROR)
> > +    }
> > +
> > +    /// Runtime suspend callback.
> > +    fn runtime_suspend<'a>(
> > +        _dev: &'a Self::DeviceType,
> > +        _reg_data: &'a Self::RegistrationData<'a>,
> > +        _payload: Self::ActivePayload<'a>,
> > +    ) -> PMCallbackResult<Self::SuspendedPayload<'a>, Self::ActivePayload<'a>> {
> > +        build_error!(VTABLE_DEFAULT_ERROR)
> > +    }
> > +}
> > +
> > +/// RAII guard for ongoing runtime PM payload transition.
> > +///
> > +/// For most of the callbacks this guard is not necessarily needed as
> > +/// the callbacks themselves are being serialized by the runtime PM C code.
> > +/// Still, some like runtime_idle are exempt from that.
> > +#[cfg_attr(not(CONFIG_PM), allow(unused))]
> > +struct PayloadGuard<'a> {
> > +    busy: &'a AtomicFlag,
> > +}
> > +
> > +impl Drop for PayloadGuard<'_> {
> > +    fn drop(&mut self) {
> > +        self.busy.store(false, ordering::Release);
> > +    }
> > +}
> > +
> > +/// Payload associated with the given runtime power state of a device.
> > +#[cfg_attr(not(CONFIG_PM), allow(unused))]
> > +pub enum RuntimeStatePayload<Active, Suspended> {
> > +    /// Payload associated with the runtime active PM state of a device
> > +    Active(Active),
> > +    /// Payload associated with the runtime suspended PM state of a device
> > +    Suspended(Suspended),
> > +}
> > +
> > +#[cfg_attr(not(CONFIG_PM), allow(unused))]
> > +struct Payload<'a, T:PMOps> {
> > +    in_flight: AtomicFlag,
> > +    inner: UnsafeCell<ManuallyDrop<RuntimeStatePayload<T::ActivePayload<'a>, T::SuspendedPayload<'a>>>>,
> > +}
> > +
> > +#[cfg_attr(not(CONFIG_PM), allow(unused))]
> > +impl<'a, T:PMOps> Payload<'a, T> {
> > +    /// Attempts to acquire exclusive access to the runtime PM payload.
> > +    ///
> > +    /// Returns `EBUSY` if another runtime PM callback is already transitioning the
> > +    /// payload.
> > +    fn acquire(&self) -> Result<PayloadGuard<'_>> {
> > +        self.in_flight
> > +            .cmpxchg(false, true, ordering::Acquire)
> > +            .map_err(|_| EBUSY)?;
> > +        Ok(PayloadGuard {
> > +            busy: &self.in_flight,
> > +        })
> > +    }
> > +}
> > +
> > +impl<T:PMOps> Drop for Payload<'_, T> {
> > +    fn drop(&mut self) {
> > +        // SAFETY: teardown drained PM callbacks and the slot holds a `P`
> > +        unsafe {
> > +            ManuallyDrop::drop(self.inner.get_mut());
> > +        }
> > +    }
> > +}
> > +
> > +// SAFETY: Although Payload's `inner` is an `UnsafeCell`, it is only accessed
> > +// after `in_flight` has been acquired. The AtomicFlag flag serializes all mutable
> > +// access to the payload, and `PayloadGuard` clears the flag when the access ends.
> > +unsafe impl<T:PMOps> Sync for Payload<'_, T> {}
> > +
> > +#[derive(Clone, Copy, PartialEq, Eq)]
> > +#[repr(i32)]
> > +enum PMContextState {
> > +    /// The PM registration is alive, but runtime PM has not been enabled.
> > +    Disabled = 0,
> > +    /// Enabling runtime PM has been initiated but has not completed just yet
> > +    Enabling = 1,
> > +    /// The runtime PM has been enabled. Intended to be balanced by
> > +    /// `disable()` or `Registration::drop()`
> > +    Enabled = 2,
> > +    /// Disabling runtime PM has been initiated but has not completed just yet
> > +    Disabling = 3,
> > +    /// The owning `Registration` is being dropped or has been dropped.
> > +    /// Stale cloned `PMContext`s may still exist, but once this state is
> > +    /// visible, runtime PM cannot be re-enabled.
> > +    Closing = 4,
> > +}
> > +
> > +// SAFETY: `PMContextState` has the same size and alignment as `i32`, and all
> > +// values written through `Atomic<PMContextState>` are valid `PMContextState`
> > +// discriminants.
> > +unsafe impl AtomicType for PMContextState {
> > +    type Repr = i32;
> > +}
> > +
> > +#[pin_data]
> > +struct PMContextInner<'a, T: PMOps> {
> > +    dev: &'a Device<Bound>,
> > +    /// State owned by the runtime PM registration
> > +    state: Atomic<PMContextState>,
> > +    /// A synchronization point for all pending callbacks to finish.
> > +    #[pin]
> > +    guard: Srcu,
> > +    /// Optional driver-selected runtime PM request PMProfiles.
> > +    ///
> > +    /// Set of runtime PM predefined PMProfiles that can be used by the driver
> > +    /// when requesting a PM transition. This might be useful when a driver
> > +    /// has several different PM usage patterns.
> > +    /// See [PMProfile] for more details.
> > +    profiles: KVec<PMProfile>,
> > +    /// Set of PM config options applied for associated device.
> > +    configs: KVec<PMConfig>,
> > +    _marker: PhantomData<fn() -> T>,
> > +}
> > +
> > +/// Runtime PM context tied to a device.
> > +///
> > +/// Needs to be dropped from sleepable context.
> > +#[pin_data]
> > +pub struct PMContext<'r, 'a, T: PMOps> {
> > +    inner: &'r PMContextInner<'a, T>,
> > +}
> > +
> > +impl<'r, 'a, T: PMOps> PMContext<'r, 'a, T> {
> > +    /// Driver-provided runtime PM operations.
> > +    ///
> > +    /// A driver implements this trait to handle runtime PM
> > +    /// transitions for its device type.
> > +    ///
> > +    /// Each callback receives the device, its registration data
> > +    /// and the current payload.
> > +    /// On success, it returns the payload to keep for the next
> > +    /// transition. On failure, it returns the payload together
> > +    /// with the error so the previous, or otherwise sane state
> > +    /// can be preserved.
> > +    #[cfg(CONFIG_PM)]
> > +    pub(crate) const PM_OPS: bindings::dev_pm_ops = bindings::dev_pm_ops {
> > +        runtime_resume: if T::HAS_RUNTIME_RESUME {
> > +            Some(runtime_resume_callback::<T>)
> > +        } else {
> > +            None
> > +        },
> > +        runtime_suspend: if T::HAS_RUNTIME_SUSPEND {
> > +            Some(runtime_suspend_callback::<T>)
> > +        } else {
> > +            None
> > +        },
> > +        ..PMOPS_NONE
> > +    };
> > +
> > +    #[cfg(not(CONFIG_PM))]
> > +    pub(crate) const PM_OPS: bindings::dev_pm_ops = PMOPS_NONE;
> > +
> > +    #[inline]
> > +    fn state_transition(&self, expected: PMContextState, new: PMContextState) -> Result
> > +    {
> > +        self.inner.state.cmpxchg(expected, new, ordering::Full)
> > +        .map(|_| ())
> > +        .map_err(|actual| match (expected, actual) {
> > +            (_, PMContextState::Closing) => ENODEV,
> > +            (PMContextState::Disabled, PMContextState::Disabling)
> > +            | (PMContextState::Enabled, PMContextState::Enabling) => EBUSY,
> > +            _ => EINVAL,
> > +        })
> > +   }
> > +
> > +    /// Enable runtime PM
> > +    pub fn enable(&self, state: RuntimePMState) -> Result {
> > +        let _transition_guard = self.inner.guard.read_lock();
> > +        self.state_transition(PMContextState::Disabled, PMContextState::Enabling)?;
> > +        Self::apply_config(self.inner.dev, &self.inner.configs);
> > +
> > +        match state {
> > +                RuntimePMState::Active => Request::mark_active(self.inner.dev),
> > +                RuntimePMState::Suspended => Request::mark_suspended(self.inner.dev),
> > +        }
> > +        .inspect_err(|_| {
> > +            Self::reset_config(self.inner.dev, &self.inner.configs);
> > +            let _ = self.state_transition(
> > +                    PMContextState::Enabling,
> > +                    PMContextState::Disabled,
> > +                );
> > +        })?;
> > +
> > +        Request::runtime_enable(self.inner.dev);
> > +        self.state_transition(
> > +                PMContextState::Enabling,
> > +                PMContextState::Enabled,
> > +        ).inspect_err(|e| {
> > +            if *e == ENODEV {
> > +                Request::runtime_disable(self.inner.dev);
> > +                Self::reset_config(self.inner.dev, &self.inner.configs);
> > +            }
> > +        })?;
> > +        Ok(())
> > +    }
> > +
> > +    /// Disable runtime PM
> > +    pub fn disable(&self) -> Result {
> > +        let _transition_guard = self.inner.guard.read_lock();
> > +        self.state_transition(
> > +                PMContextState::Enabled,
> > +                PMContextState::Disabling,
> > +        )?;
> > +
> > +        Request::runtime_disable(self.inner.dev);
> > +        Self::reset_config(self.inner.dev, &self.inner.configs);
> > +
> > +        let _  = self.state_transition(
> > +             PMContextState::Disabling,
> > +             PMContextState::Disabled
> > +        );
> > +        Ok(())
> > +    }
> > +
> > +    /// Returns whether the runtime PM state is active.
> > +    #[inline]
> > +    pub fn active(&self) -> bool {
> > +        Request::active(self.inner.dev)
> > +    }
> > +
> > +    /// Returns whether the runtime PM state is suspended.
> > +    #[inline]
> > +    pub fn suspended(&self) -> bool {
> > +        Request::suspended(self.inner.dev)
> > +    }
> > +
> > +    /// Creates a `ResumeScope` for the given PMProfile.
> > +    /// Note that for ASYNC/NOWAIT request this does not guarantee
> > +    /// the device has been resumed at the time this function returns.
> > +    #[inline]
> > +    pub fn resume(&self, profile: PMProfile) -> Result<ResumeScope<'r>> {
> > +        ResumeScope::new(self.inner.dev, profile.0)
> > +    }
> > +
> > +    /// Creates an `AwakeScope` for the given PMProfile.
> > +    /// Note that for ASYNC/NOWAIT request this does not guarantee
> > +    /// the device has been resumed at the time this function returns.
> > +    #[inline]
> > +    pub fn get(&self, profile: PMProfile) -> Result<AwakeScope<'r>> {
> > +        AwakeScope::new(self.inner.dev, profile.0 | ModeFlag::Acquire)
> > +    }
> > +
> > +    /// Creates a `RetainScope` for this device.
> > +    pub fn hold(&self) -> Result<RetainScope<'r>> {
> > +        RetainScope::new(self.inner.dev)
> > +    }
> > +
> > +    /// Creates a `RetainScope` for an active device.
> > +    pub fn try_hold_active(&self) -> Result<RetainScope<'r>> {
> > +        RetainScope::try_new(self.inner.dev)
> > +    }
> > +
> > +    /// Runs a closure while holding a `ResumeScope`.
> > +    pub fn with_resume<R>(&self, profile: PMProfile, f: impl FnOnce() -> Result<R>) -> Result<R> {
> > +        if profile.0.contains_any(ModeFlag::Async| ModeFlag::Nowait) {
> > +            return Err(EINVAL);
> > +        }
> > +        let _scope = self.resume(profile)?;
> > +        f()
> > +    }
> > +    /// Runs a closure while holding an `AwakeScope`.
> > +    pub fn with_get<R>(&self, profile: PMProfile, f: impl FnOnce() -> Result<R>) -> Result<R> {
> > +        if profile.0.contains_any(ModeFlag::Async | ModeFlag::Nowait) {
> > +            return Err(EINVAL);
> > +        }
> > +        let _scope = self.get(profile)?;
> > +        f()
> > +    }
> > +
> > +    /// Runs a closure while holding a `RetainScope`.
> > +    pub fn with_hold<R>(&self, f: impl FnOnce() -> Result<R>) -> Result<R> {
> > +        let _scope = self.hold()?;
> > +        f()
> > +    }
> > +
> > +    /// Applies runtime PM configuration options.
> > +    ///
> > +    /// Options are applied in the order provided. The currently supported
> > +    /// options do not report per-option failures.
> > +    fn apply_config(dev: &Device<Bound>, opts: &[PMConfig]) {
> > +        for opt in opts {
> > +            match opt {
> > +                // SAFETY: The `Device<Bound>` reference guarantees that `dev.as_raw()`
> > +                // yields a valid pointer to `struct device` for the duration of this call.
> > +                PMConfig::IgnoreChildren(v) => unsafe {
> > +                    bindings::pm_suspend_ignore_children(dev.as_raw(), *v)
> > +                },
> > +                // SAFETY: The `Device<Bound>` reference guarantees that `dev.as_raw()`
> > +                // yields a valid pointer to `struct device` for the duration of this call.
> > +                PMConfig::NoCallbacks => unsafe { bindings::pm_runtime_no_callbacks(dev.as_raw()) },
> > +                // SAFETY: The `Device<Bound>` reference guarantees that `dev.as_raw()`
> > +                // yields a valid pointer to `struct device` for the duration of this call.
> > +                PMConfig::IrqSafe => unsafe {
> > +                    // Do not attempt to call that more than once
> > +                    if !bindings::pm_runtime_is_irq_safe(dev.as_raw()) {
> > +                        bindings::pm_runtime_irq_safe(dev.as_raw());
> > +                    }
> > +                },
> > +                // SAFETY: The `Device<Bound>` reference guarantees that `dev.as_raw()`
> > +                // yields a valid pointer to `struct device` for the duration of this call.
> > +                PMConfig::AutoSuspend(v) => unsafe {
> > +                    bindings::__pm_runtime_use_autosuspend(dev.as_raw(), *v);
> > +                },
> > +                // SAFETY: The `Device<Bound>` reference guarantees that `dev.as_raw()`
> > +                // yields a valid pointer to `struct device` for the duration of this call.
> > +                PMConfig::AutoSuspendDelay(v) => unsafe {
> > +                    bindings::pm_runtime_set_autosuspend_delay(dev.as_raw(), *v);
> > +                    bindings::__pm_runtime_use_autosuspend(dev.as_raw(), true);
> > +                },
> > +            }
> > +        }
> > +    }
> > +
> > +    fn reset_config(dev: &Device<Bound>, opts: &[PMConfig]) {
> > +        if opts.iter().any(|opt| {
> > +            matches!(opt, PMConfig::AutoSuspend(_) | PMConfig::AutoSuspendDelay(_))
> > +        }) {
> > +             // SAFETY: `dev` remains bound and valid for this call
> > +             unsafe { bindings::__pm_runtime_use_autosuspend(dev.as_raw(), false) };
> > +        }
> > +
> > +        if opts.iter().any(|opt| {
> > +            matches!(opt, PMConfig::IgnoreChildren(_))
> > +        }) {
> > +             // SAFETY: `dev` remains bound and valid for this call
> > +             unsafe { bindings::pm_suspend_ignore_children(dev.as_raw(), false) };
> > +        }
> > +    }
> > +
> > +    /// Get a borrowed reference to PM profiles associated with the PM context
> > +    pub fn profiles(&self) -> &[PMProfile] {
> > +        &self.inner.profiles
> > +    }
> > +
> > +    /// Get a borrowed reference to PM configs associated with the PM context
> > +    pub fn configs(&self) -> &[PMConfig] {
> > +        &self.inner.configs
> > +    }
> > +}
> > +
> > +/// Runtime PM request profile.
> > +#[derive(Copy, Clone)]
> > +pub struct PMProfile(Mode);
> > +
> > +impl PMProfile {
> > +    /// Creates a PMProfile with default SYNC mode set.
> > +    pub const fn new() -> Self {
> > +        Self(Mode::empty())
> > +    }
> > +    /// Enables async PM operations for this PMProfile.
> > +    pub const fn r#async(self) -> Self {
> > +        Self(Mode(self.0 .0 | ModeFlag::Async as u32))
> > +    }
> > +    /// Use autosuspend
> > +    pub const fn auto(self) -> Self {
> > +        Self(Mode(self.0 .0 | ModeFlag::Auto as u32))
> > +    }
> > +    /// Requests idle handling for this PMProfile.
> > +    pub const fn idle(self) -> Self {
> > +        Self(Mode(self.0 .0 | ModeFlag::Idle as u32))
> > +    }
> > +    /// Do not wait for concurrent requests to finish.
> > +    pub const fn nowait(self) -> Self {
> > +        Self(Mode(self.0 .0 | ModeFlag::Nowait as u32))
> > +    }
> > +}
> > +
> > +impl Default for PMProfile {
> > +    fn default() -> Self {
> > +        Self::new()
> > +    }
> > +}
> > +
> > +/// Configuration knobs for runtime PM.
> > +pub enum PMConfig {
> > +    /// Ignore child devices when suspending.
> > +    IgnoreChildren(bool),
> > +    /// Disable runtime PM callbacks.
> > +    NoCallbacks,
> > +    /// Mark device as IRQ-safe for runtime PM.
> > +    /// Runtime PM callbacks run with local interrupts
> > +    /// disabled and must not sleep
> > +    IrqSafe,
> > +    /// Enable or disable autosuspend.
> > +    AutoSuspend(bool),
> > +    /// Set autosuspend delay (milliseconds).
> > +    AutoSuspendDelay(i32),
> > +}
> > +
> > +/// Runtime PM data stored within the `struct device_private` during
> > +/// runtime PM registration.
> > +///
> > +#[repr(C)]
> > +#[pin_data]
> > +struct RegistrationData<'a, T: PMOps> {
> > +    payload: Payload<'a, T>,
> > +    #[cfg_attr(not(CONFIG_PM), allow(dead_code))]
> > +    #[pin]
> > +    data: T::RegistrationData<'a>,
> > +    _marker: PhantomData<&'a mut T>,
> > +}
> > +
> > +/// Runtime PM registration for a device.
> > +///
> > +/// A `Registration` installs the `RegistrationData` alonw with the runtime
> > +/// payload, used by the generated [`PMOps`] callbacks and owns
> > +/// the corresponding teardown.
> > +///
> > +/// Dropping the registration disables runtime PM, waits for in-flight runtime PM
> > +/// callbacks to complete, and then removes the stored registration data.
> > +#[pin_data(PinnedDrop)]
> > +pub struct Registration<'a, T>
> > +where
> > +    T:PMOps,
> > +{
> > +    ctx: PMContext<'inner, 'a,  T>,
> > +    #[pin]
> > +    inner: PMContextInner<'a, T>,
> > +    #[pin]
> > +    data: RegistrationData<'a, T>,
> > +}
> > +
> > +impl<'a, T: PMOps> Registration<'a, T> {
> > +    /// Creates a runtime PM registration for `dev`.
> > +    ///
> > +    /// The provided profiles and configuration are stored in the associated
> > +    /// [`PMContext`]. The `initial_payload` is expected to reflect current
> > +    /// power state of the device.
> > +    ///
> > +    /// The device must use the callback represented by `ops`, generated
> > +    /// for the same bus adapter and driver pair `(D, T)`.
> > +    ///
> > +    /// # Safety
> > +    ///
> > +    /// The returned [`Registration`] object cannot be mem::forgotten,
> > +    /// or it's [`Drop`] implementation cannot be skipped in any way.
> > +    ///
> > +    pub unsafe fn new<E>(
> > +        dev: &'a Device<Core<'_>>,
> > +        ops: &'static Ops<T>,
> > +        profiles: Option<KVec<PMProfile>>,
> > +        configs: Option<KVec<PMConfig>>,
> > +        data: impl PinInit<<T as PMOps>::RegistrationData<'a>, E> + 'a,
> > +        initial_payload: RuntimeStatePayload<T::ActivePayload<'a>, T::SuspendedPayload<'a>>,
> > +    ) -> impl PinInit<Self, Error> + 'a
> > +    where
> > +        Error: From<E>,
> > +    {
> > +         let dev: &'a Device<Bound> = dev;
> > +
> > +       try_pin_init!(Self {
> > +           _: {
> > +               // SAFETY: For the duration of this call, `dev` is a valid `Device<Core>`,
> > +               // and so is its raw `struct device` pointer.
> > +               let pm =  unsafe { (*(*dev.as_raw()).driver).pm };
> > +               if  pm != ops.as_raw() && (cfg!(CONFIG_PM) || !pm.is_null()) {
> > +                   return Err(EINVAL);
> > +               }
> > +               // SAFETY: Construction has exclusive access to this slot.
> > +               if !unsafe {
> > +                    (*(*dev.as_raw()).p).rust.pm_registration_data
> > +               }.is_null() {
> > +                   return Err(EBUSY);
> > +               }
> > +           },
> > +           inner <- try_pin_init!(PMContextInner {
> > +               dev,
> > +               state: Atomic::new(PMContextState::Disabled),
> > +               guard <- new_srcu!("rpm"),
> > +               profiles: profiles.unwrap_or_default(),
> > +               configs: configs.unwrap_or_default(),
> > +               _marker: PhantomData,
> > +           }),
> > +           ctx : PMContext { inner: inner.get_ref(), },
> > +           data <- try_pin_init!(RegistrationData {
> > +                data <- data,
> > +                payload: Payload {in_flight: AtomicFlag::new(false), inner: UnsafeCell::new(ManuallyDrop::new(initial_payload))},
> > +                _marker: PhantomData
> > +            }? E),
> > +            _: {
> > +                let ptr: NonNull<RegistrationData<'a, T>> =
> > +                    NonNull::from(data.as_ref().get_ref());
> > +                // SAFETY: The device is not yet registered, and neither is
> > +                // the runtime pm beingenabled - as such, there is no
> > +                // cuncurency here
> > +                unsafe {
> > +                    (*(*dev.as_raw()).p).rust.pm_registration_data =
> > +                        ptr.cast::<core::ffi::c_void>().as_ptr();
> > +                };
> > +
> > +            }
> > +       })
> > +
> > +   }
> > +    /// Returns the runtime PM context associated with this registration.
> > +    pub fn get_ctx(&self) -> PMContext<'_, 'a,  T> {
> > +        PMContext{ inner: &self.inner }
> > +    }
> > +}
> > +
> > +#[pinned_drop]
> > +impl<'a, T: PMOps> PinnedDrop for Registration<'a, T> {
> > +    fn drop(self: Pin<&mut Self>) {
> > +        // `self.inner.dev` is the device this registration was
> > +        // created for. Runtime PM is disabled first, and `pm_runtime_barrier`
> > +        // waits for pending runtime PM work/callbacks before the callback data
> > +        // is removed below.
> > +        // Furthermore, prevent any stale `PMContext`s from re-enabling runtime
> > +        // PM after teardown starts.
> > +        let prev = self.inner.state.xchg(PMContextState::Closing, ordering::Full);
> > +
> > +        self.inner.guard.synchronize();
> > +
> > +        if prev == PMContextState::Enabled {
> > +            Request::runtime_disable(self.inner.dev);
> > +            PMContext::<T>::reset_config(self.inner.dev, &self.inner.configs);
> > +        }
> > +
> > +        Request::barrier(self.inner.dev);
> > +
> > +        // SAFETY: The pointer  was stored by `Registration::new`.
> > +        // Runtime PM has been disabled and drained above, so generated
> > +        // callbacks can no longer borrow this data.
> > +        unsafe {
> > +            (*(*self.inner.dev.as_raw()).p).rust.pm_registration_data = core::ptr::null_mut();
> > +        }
> > +    }
> > +}
> > --
