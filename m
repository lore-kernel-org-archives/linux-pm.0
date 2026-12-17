Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510079;
	b=lx54vjaQr+Z3i2q2HfGE/6VT2FgloQz54OctalOT4L4QyGDDbTCUU4u8+awArDXJzypW
	 B6qu4lxO+lbFnzyQSPw0ZIRvObjiurvfJ0gjNFsexaSNgeNuyOeF8aKJFe2Xm7CfS7V4Z
	 amnZyKv0NeC27RBOskcWk0C5yC2qxrPenxEih6IiOl30SJFPBlsFtWKbgTLQZgllnXvWq
	 HiKfjjX1ttamwAYA8cJeN6p26Iltq8KNE8vRFtDkQ/G06jKTxwkG4/hZQkWHyDPlfdUtR
	 djIETE9qXnupU27+CuObCtZ34U/qo7UwagjYo+XJGzBPPPV/hqWsJCPY4AIkwDra6cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510079;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=NH8dYe+GWIOtkXpHiq2r346PEQGvz8BLjiqrlUrR/2w=;
	b=25kPN6WoFN0If0vZxL904u/FkoLMtUC7RGrKdmW24APkT6RTMUlt5UOlAhtOYDYed5Tv
	 23ZbQ0i46e98Obuy1JGkLKcjTizCzmQ/a+NSUqR1VhPUnedy2Q0XEYMPCFRnBCCBNvuIy
	 REBJ52ob2NvxG40hNf9PjvbyyEydbPpsH02vezA+3PNidLBO/SiloUbvhZnuA7IwP4DsT
	 BnO30xRIkAhPlEQ39g0s87dAUqddB8h/Im/raO6cF92LYXnMEGMWJMFBHJU1W8JDCqZDq
	 gskTNLwiEImvRc/ul4eXc4d5hER3rOncz4omAqO8NTi4CVd0MS8u66c+g9KBgc3UC8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BChfGn8w;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70BB1606A323;
	Thu, 17 Dec 2026 12:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70BB1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BChfGn8w
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B9C761476;
	Thu, 17 Dec 2026 04:21:14 -0800 (PST)
Received: from arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 093E93F628;
	Thu, 17 Dec 2026 04:21:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797510077; bh=V6mI5SpiZpOlyXBP2KI8OLmCZmnVJGRhjVZvfHkvM4k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=BChfGn8wlmwLEOZJQ14MVuRjdiuxxSEBbvpn3hcwg96DLmqKfL3GnxfNdOEvxmyKb
	 zD07YRf+voKOShLQ459dtuCFxg61n7TQ7cny0q9YqyWeuuSBGOffAjJAAP6iHyRktc
	 pinsfNotdsBVO3bcYnfn+jqHsPLyOQHmUc0Ax8UY=
Date: Thu, 17 Dec 2026 13:21:04 +0100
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
Subject: Re: [PATCH v7 1/3] rust: add runtime PM support
Message-ID: <ayPTsCzOK-6PwCKe@arm.com>
References: <20261217105624.3301134-1-beata.michalska@arm.com>
 <20261217105624.3301134-2-beata.michalska@arm.com>
 <CAJZ5v0i8LH+J1EU0YDUguzrdVT-5gQNDG+QKjzdTkdvSjX91Fw@mail.gmail.com>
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
In-Reply-To: <CAJZ5v0i8LH+J1EU0YDUguzrdVT-5gQNDG+QKjzdTkdvSjX91Fw@mail.gmail.com>

On Thu, Dec 17, 2026 at 12:28:06PM +0100, Rafael J. Wysocki (Intel) wrote:
> On Thu, Dec 17, 2026 at 11:57 AM Beata Michalska
> <beata.michalska@arm.com> wrote:
> >
> > Add a Rust abstraction for Linux runtime power management, allowing
> > Rust drivers to implement runtime PM callbacks (resume & suspend for
> > the time being) and issue runtime PM requests through scope guards.
> >
> > Runtime PM is managed through a pinned `Registration` tied to the
> > device's bound lifetime. The registration stores driver-provided data
> > and a payload representing the current runtime PM state of the device.
> > Activating the registration configures runtime PM, establishes the
> > initial power state and enables runtime PM. Dropping the registration
> > disables runtime PM and drains pending callbacks before releasing
> > the associated data.
> >
> > Registration::new is limited to platform devices for now. A PCI driver
> > enabling runtime PM must drop the PCI core's probe-time usage reference
> > during probe and reacquire it during remove. That pairing needs work in
> > the unbind path; the registration's drop-time teardown alone is too
> > late. PMOps remains bus-agnostic because it describes typed callbacks,
> > while registration construction enforces the lifecycle currently
> > supported by this series.
> >
> > Drivers implement their callbacks through the PMOps trait with
> > separate payload types for the active and suspended states.
> > Typed `dev_pm_ops` references associate the callbacks with the
> > corresponding bus adapter and device type.
> > Each transition takes ownership of the current payload and returns
> > either the payload for the new state or, on failure, the original
> > state payload along with an error. This allows drivers to carry
> > resources across power transitions without having to manage their
> > ownership separately.
> >
> > An active registration provides a borrowed PMContext through which
> > drivers can issue scoped runtime PM requests:
> >  - `ActiveScope` resumes the device and holds a usage reference.
> >  - `RequestedScope` requests an asynchronous resume and holds
> >    a usage reference without waiting for the device to become
> >    active.
> >  - `ReferencedScope` holds a usage reference without requesting
> >    resume,
> >  - `ActiveReferencedScope` holds a usage reference only if
> >    a device is already active
> >  - `DisabledScope` temporarily disables runtime PM.
> >
> > For scopes that request resume, the corresponding release operation
> > is selected independently of the acquisition, i.e.:
> >
> >          pm.get::<Autosuspend<mode::Async>>()?
> >
> > resumes the device synchronously and requests autosuspend when the
> > guard is dropped.
> >
> > The guards balance runtime PM requests on drop, with explicit release
> > available where the result of the release operation matters. Closure
> > helpers are also provided for operations confined to a single call.
> >
> > The abstraction retains the request semantics of the C runtime PM
> > core.
> >
> > Signed-off-by: Beata Michalska <beata.michalska@arm.com>
> 
> So I did not respond to your last reply, but this was not because I
> didn't want to.  I just didn't have enough time to get to it over the
> last several days.
> 
> So please bear with me and I'll do my best to get back to this, but
> that will not be today or tomorrow, sorry about that.

No worries, I've been swamped myself and it does not look like it will change
anytime soon.

Please take your time.
I'll be away till next year soon so there is no rush I think.
And the offer of having a call to go through the changes still stands.

---
BR
Beata
> 
> > ---
> >  drivers/base/base.h             |    7 +
> >  rust/bindings/bindings_helper.h |    1 +
> >  rust/helpers/helpers.c          |    1 +
> >  rust/helpers/pm_runtime.c       |  105 +++
> >  rust/kernel/device.rs           |    1 +
> >  rust/kernel/device/pm.rs        | 1355 +++++++++++++++++++++++++++++++
> >  6 files changed, 1470 insertions(+)
> >  create mode 100644 rust/helpers/pm_runtime.c
> >  create mode 100644 rust/kernel/device/pm.rs
> >
> > diff --git a/drivers/base/base.h b/drivers/base/base.h
> > index 866b2beb6baa..90fe22cb176b 100644
> > --- a/drivers/base/base.h
> > +++ b/drivers/base/base.h
> > @@ -105,6 +105,8 @@ struct driver_private {
> >   *                        dev_err_probe() for later retrieval via debugfs
> >   * @device: pointer back to the struct device that this structure is
> >   *         associated with.
> > + * @rust: private data used exclusively by the Rust driver core
> > + * @rust.pm_registration_data: runtime PM registration data for Rust drivers.
> >   * @dead: This device is currently either in the process of or has been
> >   *       removed from the system. Any asynchronous events scheduled for this
> >   *       device should exit without taking any action.
> > @@ -121,6 +123,11 @@ struct device_private {
> >         const struct device_driver *async_driver;
> >         char *deferred_probe_reason;
> >         struct device *device;
> > +#ifdef CONFIG_RUST
> > +       struct {
> > +               void *pm_registration_data;
> > +       } rust;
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
> > index 000000000000..4f0cb0715f1f
> > --- /dev/null
> > +++ b/rust/helpers/pm_runtime.c
> > @@ -0,0 +1,105 @@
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
> > +void rust_helper_pm_runtime_irq_safe(struct device *dev)
> > +{
> > +       pm_runtime_irq_safe(dev);
> > +}
> > +
> > +__rust_helper
> > +bool rust_helper_pm_runtime_is_irq_safe(struct device *dev)
> > +{
> > +       return pm_runtime_is_irq_safe(dev);
> > +}
> > +
> > +__rust_helper
> > +void rust_helper_pm_runtime_enable(struct device *dev)
> > +{
> > +       pm_runtime_enable(dev);
> > +}
> > +
> > +__rust_helper
> > +void rust_helper_pm_runtime_disable(struct device *dev)
> > +{
> > +       pm_runtime_disable(dev);
> > +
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
> > +__rust_helper
> > +void rust_helper___pm_runtime_use_autosuspend(struct device *dev, bool use)
> > +{
> > +       __pm_runtime_use_autosuspend(dev, use);
> > +}
> > +
> > +__rust_helper
> > +void rust_helper_pm_runtime_set_autosuspend_delay(struct device *dev, int delay)
> > +{
> > +       pm_runtime_set_autosuspend_delay(dev, delay);
> > +}
> > +
> > +__rust_helper void rust_helper_pm_runtime_barrier(struct device *dev) {}
> > +__rust_helper void rust_helper_pm_runtime_no_callbacks(struct device *dev) {}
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
> > index 000000000000..10edbfa5c09b
> > --- /dev/null
> > +++ b/rust/kernel/device/pm.rs
> > @@ -0,0 +1,1355 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +
> > +//! Rust Runtime Power Management abstraction.
> > +//!
> > +//! C header: [`include/linux/pm_runtime.h`](srctree/include/linux/pm_runtime.h)
> > +
> > +use crate::{
> > +    bindings,
> > +    device::{
> > +        AsBusDevice, //
> > +        Bound,
> > +        Core,
> > +        Device,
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
> > +};
> > +
> > +use core::{
> > +    cell::UnsafeCell,
> > +    marker::{
> > +        PhantomData,
> > +        PhantomPinned, //
> > +    },
> > +    mem::ManuallyDrop,
> > +    ptr::NonNull, //
> > +};
> > +
> > +use mode_flags::{Mode, ModeFlag};
> > +// Runtime PM operation modes used purely internally.
> > +mod mode_flags {
> > +    // The macro forces pub on implemented methods
> > +    #![allow(unreachable_pub, dead_code)]
> > +
> > +    use crate::prelude::*;
> > +
> > +    kernel::impl_flags! {
> > +        /// Runtime Power Management modes that determine how a particular PM
> > +        /// transition is to be carried out.
> > +        /// Corresponds to C Runtime PM flag argument bits:
> > +        /// - `RPM_ASYNC`
> > +        /// - `RPM_GET_PUT`
> > +        /// - `RPM_AUTO`
> > +        /// Synchronous mode is represented as `Mode::empty()`,
> > +        /// which is the default mode.
> > +        #[derive(Clone, Copy)]
> > +        pub(super) struct Mode(u32);
> > +
> > +        /// Single RPM mode
> > +        #[derive(Clone, Copy, PartialEq, Eq, Debug)]
> > +        pub(super) enum ModeFlag {
> > +            /// Allow asynchronous PM operations.
> > +            Async = bindings::RPM_ASYNC,
> > +            /// Acquire a runtime-PM usage reference.
> > +            Acquire = bindings::RPM_GET_PUT,
> > +            /// Use autosuspend.
> > +            Auto = bindings::RPM_AUTO,
> > +        }
> > +    }
> > +
> > +    impl From<Mode> for c_int {
> > +        #[inline]
> > +        fn from(mode: Mode) -> c_int {
> > +            mode.0 as c_int
> > +        }
> > +    }
> > +}
> > +
> > +/// Scope guard for a runtime PM operation.
> > +///
> > +/// `Tag` identifies the runtime PM operation performed upon acquisition
> > +/// of the guard, while `R` determines its counterpart, performed upon
> > +/// explicit release or implicit drop.
> > +///
> > +/// Explicit release allows the result of the counterpart operation to
> > +/// be propagated, whereas dropping the guard discards it.
> > +struct Scope<'a, Tag, R: ReleaseOp> {
> > +    dev: &'a Device<Bound>,
> > +    _marker: PhantomData<(Tag, R)>,
> > +}
> > +
> > +impl<'a, Tag, R: ReleaseOp> Scope<'a, Tag, R> {
> > +    fn release(&self) -> Result {
> > +        R::release(self.dev, private::Token)
> > +    }
> > +}
> > +
> > +impl<'a, Tag, R: ReleaseOp> Drop for Scope<'a, Tag, R> {
> > +    fn drop(&mut self) {
> > +        let _ = self.release();
> > +    }
> > +}
> > +
> > +/// Device resumed with an increment of the runtime PM usage count.
> > +struct Active;
> > +/// Resume requested with an increment of the device's PM usage count.
> > +/// No guarantee the device is active.
> > +struct Requested;
> > +/// Usage count increment without a resume request.
> > +struct Referenced;
> > +/// Usage count increment without a resume request for an active device
> > +struct ReferencedActive;
> > +/// Runtime PM temporarily disabled
> > +struct Disabled;
> > +
> > +/// Acquires a runtime-PM usage reference and keeps the device powered.
> > +///
> > +/// Drop behaviour driven by the [`ReleaseOp`] type parameter.
> > +///
> > +/// The guard must be dropped from a context matching the requested transition
> > +/// mode: sync vs async.
> > +#[must_use = "dropping this guard releases its runtime PM hold"]
> > +pub struct ActiveScope<'a, R: ReleaseOp>(Scope<'a, Active, R>);
> > +
> > +impl<'a, R: ReleaseOp> ActiveScope<'a, R> {
> > +    #[inline]
> > +    fn new(dev: &'a Device<Bound>) -> Result<Self> {
> > +        Request::resume(dev, ModeFlag::Acquire.into()).inspect_err(|_| {
> > +            Request::put_noidle(dev);
> > +        })?;
> > +
> > +        Ok(Self(Scope::<Active, R> {
> > +            dev,
> > +            _marker: PhantomData,
> > +        }))
> > +    }
> > +
> > +    #[inline]
> > +    fn release_inner(&self) -> Result {
> > +        self.0.release()
> > +    }
> > +
> > +    /// Explicitly release the scope
> > +    ///
> > +    /// This should be used in favor of regular drop, when error handling
> > +    /// is required.
> > +    #[inline]
> > +    pub fn release(self) -> Result {
> > +        ManuallyDrop::new(self).release_inner()
> > +    }
> > +}
> > +
> > +/// Acquires a runtime-PM usage reference and requests asynchronous resume
> > +/// of the device.
> > +///
> > +/// Successfully obtaining the scope guard does not guarantee the device
> > +/// has been resumed.
> > +///
> > +/// Drop behaviour driven by the [`ReleaseOp`] type parameter.
> > +///
> > +/// The guard must be dropped from a context matching the requested transition
> > +/// mode: sync vs async.
> > +#[must_use = "dropping this guard releases its runtime PM hold"]
> > +pub struct RequestedScope<'a, R: ReleaseOp>(Scope<'a, Requested, R>);
> > +
> > +impl<'a, R: ReleaseOp> RequestedScope<'a, R> {
> > +    fn new(dev: &'a Device<Bound>) -> Result<Self> {
> > +        Request::resume(dev, ModeFlag::Acquire | ModeFlag::Async)
> > +        .or_else(|err|
> > +            // A resume is already running and this is an async request
> > +            // or .... suspend is running and resume has been queued
> > +            if err == EINPROGRESS {
> > +                Ok(())
> > +            } else {
> > +                Err(err)
> > +            }
> > +        )
> > +        .inspect_err(|_| {
> > +            Request::put_noidle(dev);
> > +        })?;
> > +
> > +        Ok(Self(Scope::<Requested, R> {
> > +            dev,
> > +            _marker: PhantomData,
> > +        }))
> > +    }
> > +
> > +    #[inline]
> > +    fn release_inner(&self) -> Result {
> > +        self.0.release()
> > +    }
> > +
> > +    /// Explicitly release the scope
> > +    ///
> > +    /// This should be used in favor of regular drop when error handling is
> > +    /// required.
> > +    #[inline]
> > +    pub fn release(self) -> Result {
> > +        ManuallyDrop::new(self).release_inner()
> > +    }
> > +}
> > +
> > +/// Increases the PM usage reference count regardless of the current runtime
> > +/// state.
> > +///
> > +/// On drop, the usage reference count is being balanced.
> > +#[must_use = "dropping this guard releases its runtime PM hold"]
> > +pub struct ReferencedScope<'a>(Scope<'a, Referenced, PutNoIdle>);
> > +
> > +impl<'a> ReferencedScope<'a> {
> > +    #[inline]
> > +    fn new(dev: &'a Device<Bound>) -> Self {
> > +        Request::get_noresume(dev);
> > +        Self(Scope::<Referenced, PutNoIdle> {
> > +            dev,
> > +            _marker: PhantomData,
> > +        })
> > +    }
> > +
> > +    #[inline]
> > +    fn release_inner(&self) -> Result {
> > +        self.0.release()
> > +    }
> > +
> > +    /// Explicitly release the scope
> > +    ///
> > +    /// This should be used in favor of regular drop when error handling is
> > +    /// required.
> > +    #[inline]
> > +    pub fn release(self) -> Result {
> > +        ManuallyDrop::new(self).release_inner()
> > +    }
> > +}
> > +
> > +/// Prevents the device from getting suspended if already active
> > +/// by holding the usage reference count.
> > +///
> > +/// On drop, the usage reference count is being balanced.
> > +#[must_use = "dropping this guard releases its runtime PM hold"]
> > +pub struct ActiveReferencedScope<'a>(Scope<'a, ReferencedActive, PutNoIdle>);
> > +impl<'a> ActiveReferencedScope<'a> {
> > +    #[inline]
> > +    fn new(dev: &'a Device<Bound>) -> Result<Self> {
> > +        Request::get_if_active(dev)?;
> > +        Ok(Self(Scope::<ReferencedActive, PutNoIdle> {
> > +            dev,
> > +            _marker: PhantomData,
> > +        }))
> > +    }
> > +
> > +    #[inline]
> > +    fn release_inner(&self) -> Result {
> > +        self.0.release()
> > +    }
> > +
> > +    /// Explicitly release the scope
> > +    ///
> > +    /// This should be used in favor of regular drop when error handling is
> > +    /// required.
> > +    #[inline]
> > +    pub fn release(self) -> Result {
> > +        ManuallyDrop::new(self).release_inner()
> > +    }
> > +}
> > +
> > +/// Temporarily disables the runtime PM.
> > +///
> > +/// This might be useful for devices that need to opt out for runtime PM
> > +/// callbacks during system suspend/resume.
> > +///
> > +/// On drop, the runtime PM gets re-enabled.
> > +#[must_use = "dropping this guard re-enables runtime PM for the device"]
> > +pub struct DisabledScope<'a>(
> > +    // Never read directly; its destructor re-enables runtime PM.
> > +    #[allow(dead_code)] Scope<'a, Disabled, Reenable>,
> > +);
> > +
> > +impl<'a> DisabledScope<'a> {
> > +    #[inline]
> > +    fn new(dev: &'a Device<Bound>) -> Self {
> > +        Request::runtime_disable(dev);
> > +        Self(Scope::<Disabled, Reenable> {
> > +            dev,
> > +            _marker: PhantomData,
> > +        })
> > +    }
> > +}
> > +
> > +mod private {
> > +    // Restrict trait implementations and invocations of
> > +    // `ReleaseOp::release()`
> > +    pub struct Token;
> > +}
> > +
> > +/// Defines the runtime PM action taken when a scope ends,
> > +/// and one that complements the operation performed upon guard acquisition.
> > +///
> > +/// For scopes that hold a usage reference, the mode determines how the counter
> > +/// operation is being handled: by checking whether the device is idle,
> > +/// requesting suspend or autosuspend, or simply decrementing the usage count.
> > +/// `Sync` and `Async` select how the PM request is made; neither implies
> > +/// that the device will be suspended when the scope ends.
> > +///
> > +/// The action runs when the guard is dropped or explicitly released, where
> > +/// supported. Drop discards any error from the action.
> > +///
> > +pub trait ReleaseOp {
> > +    #[doc(hidden)]
> > +    fn release(dev: &Device<Bound>, token: private::Token) -> Result;
> > +}
> > +
> > +/// Execution modes for runtime PM operations.
> > +pub mod mode {
> > +    /// Synchronous request.
> > +    ///
> > +    /// The requested operation is handled synchronously before control
> > +    /// returns to the caller.
> > +    pub struct Sync;
> > +
> > +    /// Asynchronous request.
> > +    ///
> > +    /// The requested operation may be deferred, with control returning
> > +    /// to the caller without waiting for its completion.
> > +    pub struct Async;
> > +}
> > +
> > +/// Request idle check upon releasing the guard.
> > +///
> > +/// The type parameter specifies whether the request should be undertaken
> > +/// synchronously or asynchronously.
> > +pub struct Idle<M>(PhantomData<M>);
> > +/// Request suspend of the device.
> > +///
> > +/// The type parameter specifies whether the request should be undertaken
> > +/// synchronously or asynchronously.
> > +pub struct Suspend<M>(PhantomData<M>);
> > +/// Request autosuspend (implies marking last busy time for the device).
> > +///
> > +/// The type parameter specifies whether the request should be undertaken
> > +/// synchronously or asynchronously.
> > +pub struct Autosuspend<M>(PhantomData<M>);
> > +/// Decrement the pm usage reference count
> > +/// (Intentionally private)
> > +struct PutNoIdle;
> > +/// Re-enable the temporarily disabled runtime PM
> > +/// (Intentionally private)
> > +struct Reenable;
> > +
> > +impl ReleaseOp for Idle<mode::Sync> {
> > +    #[inline]
> > +    fn release(dev: &Device<Bound>, _: private::Token) -> Result {
> > +        Request::idle(dev, ModeFlag::Acquire.into())
> > +    }
> > +}
> > +
> > +impl ReleaseOp for Idle<mode::Async> {
> > +    #[inline]
> > +    fn release(dev: &Device<Bound>, _: private::Token) -> Result {
> > +        Request::idle(dev, ModeFlag::Acquire | ModeFlag::Async)
> > +    }
> > +}
> > +
> > +impl ReleaseOp for Autosuspend<mode::Sync> {
> > +    #[inline]
> > +    fn release(dev: &Device<Bound>, _: private::Token) -> Result {
> > +        Request::mark_last_busy(dev);
> > +        Request::suspend(dev, ModeFlag::Acquire | ModeFlag::Auto)
> > +    }
> > +}
> > +
> > +impl ReleaseOp for Autosuspend<mode::Async> {
> > +    #[inline]
> > +    fn release(dev: &Device<Bound>, _: private::Token) -> Result {
> > +        Request::mark_last_busy(dev);
> > +        Request::suspend(dev, ModeFlag::Acquire | ModeFlag::Auto | ModeFlag::Async)
> > +    }
> > +}
> > +
> > +impl ReleaseOp for Suspend<mode::Sync> {
> > +    #[inline]
> > +    fn release(dev: &Device<Bound>, _: private::Token) -> Result {
> > +        Request::suspend(dev, ModeFlag::Acquire.into())
> > +    }
> > +}
> > +
> > +impl ReleaseOp for Suspend<mode::Async> {
> > +    #[inline]
> > +    fn release(dev: &Device<Bound>, _: private::Token) -> Result {
> > +        Request::suspend(dev, ModeFlag::Acquire | ModeFlag::Async)
> > +    }
> > +}
> > +
> > +impl ReleaseOp for PutNoIdle {
> > +    #[inline]
> > +    fn release(dev: &Device<Bound>, _: private::Token) -> Result {
> > +        Request::put_noidle(dev);
> > +        Ok(())
> > +    }
> > +}
> > +
> > +impl ReleaseOp for Reenable {
> > +    #[inline]
> > +    fn release(dev: &Device<Bound>, _: private::Token) -> Result {
> > +        Request::runtime_enable(dev);
> > +        Ok(())
> > +    }
> > +}
> > +
> > +/// Private entry points to the C runtime PM API.
> > +///
> > +/// Provides a centralized location for both, the C calls themselves,
> > +/// as well as for their safety requirements.
> > +/// Normalizes request semantics when `CONFIG_PM` is disabled,
> > +/// allowing scope acquisition and release to succeed without
> > +/// performing runtime PM operations.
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
> > +    fn resume(dev: &Device<Bound>, mode: Mode) -> Result {
> > +        // SAFETY: `dev` satisfies safety requirements documented on `Request`.
> > +        to_result(unsafe { bindings::__pm_runtime_resume(dev.as_raw(), mode.into()) })
> > +    }
> > +
> > +    #[inline]
> > +    fn suspend(dev: &Device<Bound>, mode: Mode) -> Result {
> > +        if !cfg!(CONFIG_PM) {
> > +            return Ok(());
> > +        }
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
> > +        if !cfg!(CONFIG_PM) {
> > +            return Ok(());
> > +        }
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
> > +        if !cfg!(CONFIG_PM) {
> > +            return Ok(());
> > +        }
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
> > +        unsafe { bindings::pm_runtime_disable(dev.as_raw()) };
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
> > +/// Common runtime PM callback entry point.
> > +///
> > +/// Invokes a runtime PM callback with its registration data and current payload.
> > +///
> > +/// # Safety
> > +///
> > +/// The generated extern "C" callbacks call into this helper with the raw
> > +/// `struct device *` provided by the PM core. As such, it is guaranteed that
> > +/// the `struct device` remains valid throughout the calls
> > +#[cfg(CONFIG_PM)]
> > +unsafe fn with_registration_data<'a, T, F>(dev: *mut bindings::device, cb: F) -> Result
> > +where
> > +    T: PMOps + 'a,
> > +    F: for<'cb> FnOnce(
> > +        &'cb <T as PMOps>::DeviceType,
> > +        &'cb <T as PMOps>::RegistrationData<'a>,
> > +        RuntimeStatePayload<T::ActivePayload<'a>, T::SuspendedPayload<'a>>,
> > +    ) -> PMCallbackResult<
> > +        RuntimeStatePayload<T::ActivePayload<'a>, T::SuspendedPayload<'a>>,
> > +        RuntimeStatePayload<T::ActivePayload<'a>, T::SuspendedPayload<'a>>,
> > +    >,
> > +{
> > +    // SAFETY: `dev` is provided by the PM core and remains valid
> > +    // for the duration of the callback.
> > +    let dev: &Device = unsafe { Device::from_raw(dev) };
> > +    // SAFETY: The runtime PM callback can only be triggered for a bound device.
> > +    let dev: &Device<Bound> = unsafe { dev.as_bound() };
> > +    let pm_dev: &T::DeviceType =
> > +        // SAFETY: The generated `dev_pm_ops` for `T` is installed on devices whose
> > +        // bus-specific type is `T::DeviceType`. Therefore the base `Device<Bound>`
> > +        // passed by the PM core is embedded in a valid `T::DeviceType`; the
> > +        // `AsBusDevice` implementation supplies the correct offset for this cast.
> > +        unsafe { T::DeviceType::from_device(dev) };
> > +    // SAFETY:  The `RegistrationData` must have been successfully installed
> > +    // for a device and it is guaranteed that it remains valid at least until
> > +    // the last PM callback finishes.
> > +    // This assumes runtime PM is not being controlled outside of the driver's
> > +    // remit.
> > +    let ptr = unsafe { (*(*dev.as_raw()).p).rust.pm_registration_data };
> > +    // SAFETY: `Registration::new` stores a pointer to its initialized, pinned
> > +    // `RegistrationData<T>` before enabling runtime PM. These callbacks
> > +    // belong to the same `T`. Registration teardown disables runtime PM and
> > +    // drains callbacks before clearing the pointer and dropping the data, so
> > +    // it remains valid for this callback
> > +    let reg_data: &RegistrationData<'a, T> = unsafe { &*ptr.cast::<RegistrationData<'_, T>>() };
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
> > +        Ok(next) => (next, Ok(())),
> > +        Err((current, err)) => (current, Err(err)),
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
> > +        with_registration_data::<T, _>(dev, |pm_dev, data, payload| match payload {
> > +            RuntimeStatePayload::Suspended(payload_data) => {
> > +                T::runtime_resume(pm_dev, data, payload_data)
> > +                    .map(RuntimeStatePayload::Active)
> > +                    .map_err(|(prev, err)| (RuntimeStatePayload::Suspended(prev), err))
> > +            }
> > +            other => Err((other, EINVAL)),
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
> > +        with_registration_data::<T, _>(dev, |pm_dev, data, payload| match payload {
> > +            RuntimeStatePayload::Active(payload_data) => {
> > +                T::runtime_suspend(pm_dev, data, payload_data)
> > +                    .map(RuntimeStatePayload::Suspended)
> > +                    .map_err(|(prev, err)| (RuntimeStatePayload::Active(prev), err))
> > +            }
> > +            other => Err((other, EINVAL)),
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
> > +    // All zero bit-pattern is valid.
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
> > +    ops: &'a bindings::dev_pm_ops,
> > +    _p: PhantomData<fn() -> *const A>,
> > +}
> > +
> > +/// Convenience type alias
> > +pub type OpsRef<T> = AdapterOpsRef<'static, <T as PMOps>::Adapter>;
> > +
> > +// SAFETY: `AdapterOpsRef` only contains a shared reference to an immutable
> > +// `dev_pm_ops` table and a type marker. Sharing it between threads cannot
> > +// introduce mutation or aliasing of Rust-owned state.
> > +unsafe impl<A> Sync for AdapterOpsRef<'_, A> {}
> > +
> > +impl<A> AdapterOpsRef<'_, A> {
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
> > +    #[inline]
> > +    pub(crate) const unsafe fn new_unchecked(raw: bindings::dev_pm_ops) -> Self {
> > +        const_assert!(
> > +            T::HAS_RUNTIME_RESUME == T::HAS_RUNTIME_SUSPEND,
> > +            "both runtime suspend and resume callbacks should be implemented"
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
> > +    #[inline]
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
> > +    /// Driver-specific data associated with runtime-suspended state
> > +    type SuspendedPayload<'a>: Send + 'a;
> > +    /// Driver-specific data associated with runtime-active state
> > +    type ActivePayload<'a>: Send + 'a;
> > +
> > +    /// Runtime resume callback.
> > +    fn runtime_resume<'a, 'cb>(
> > +        _dev: &'cb Self::DeviceType,
> > +        _reg_data: &'cb Self::RegistrationData<'a>,
> > +        _payload: Self::SuspendedPayload<'a>,
> > +    ) -> PMCallbackResult<Self::ActivePayload<'a>, Self::SuspendedPayload<'a>>
> > +    where
> > +        'a: 'cb,
> > +    {
> > +        build_error!(VTABLE_DEFAULT_ERROR)
> > +    }
> > +
> > +    /// Runtime suspend callback.
> > +    fn runtime_suspend<'a, 'cb>(
> > +        _dev: &'cb Self::DeviceType,
> > +        _reg_data: &'cb Self::RegistrationData<'a>,
> > +        _payload: Self::ActivePayload<'a>,
> > +    ) -> PMCallbackResult<Self::SuspendedPayload<'a>, Self::ActivePayload<'a>>
> > +    where
> > +        'a: 'cb,
> > +    {
> > +        build_error!(VTABLE_DEFAULT_ERROR)
> > +    }
> > +}
> > +
> > +/// Runtime PM operations that can be executed in atomic context.
> > +///
> > +/// # Safety
> > +///
> > +/// The implementation must ensure that the runtime PM callbacks,
> > +/// including any operations performed on the associated payloads,
> > +/// can execute with local interrupts disabled.
> > +///
> > +/// In particular, the callbacks must not sleep or invoke operations
> > +/// that require a sleepable context.
> > +pub unsafe trait IrqSafePMOps: PMOps {}
> > +
> > +/// RAII guard for ongoing runtime PM payload transition.
> > +///
> > +/// For most of the callbacks this guard is not necessarily needed as
> > +/// the callbacks themselves are being serialized by the runtime PM C code.
> > +/// Still, some like `runtime_idle` are exempt from that.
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
> > +struct Payload<'a, T: PMOps> {
> > +    in_flight: AtomicFlag,
> > +    inner: UnsafeCell<
> > +        ManuallyDrop<RuntimeStatePayload<T::ActivePayload<'a>, T::SuspendedPayload<'a>>>,
> > +    >,
> > +}
> > +
> > +#[cfg_attr(not(CONFIG_PM), allow(unused))]
> > +impl<'a, T: PMOps> Payload<'a, T> {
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
> > +impl<T: PMOps> Drop for Payload<'_, T> {
> > +    fn drop(&mut self) {
> > +        // SAFETY: teardown drained PM callbacks and the slot holds a `P`
> > +        unsafe {
> > +            ManuallyDrop::drop(self.inner.get_mut());
> > +        }
> > +    }
> > +}
> > +
> > +// SAFETY: Although Payload's `inner` is an `UnsafeCell`, it is only accessed
> > +// after `in_flight` has been acquired. The atomic flag serializes all mutable
> > +// access to the payload, and `PayloadGuard` clears the flag when the access ends.
> > +unsafe impl<T: PMOps> Sync for Payload<'_, T> {}
> > +
> > +#[derive(Clone, Copy, PartialEq, Eq)]
> > +#[repr(i32)]
> > +enum PMContextState {
> > +    Inactive = 0,
> > +    Activating = 1,
> > +    Active = 2,
> > +}
> > +
> > +// SAFETY: `PMContextState` has the same size and alignment as `i32`, and all
> > +// values written through `Atomic<PMContextState>` are valid `PMContextState`
> > +// discriminants.
> > +unsafe impl AtomicType for PMContextState {
> > +    type Repr = i32;
> > +}
> > +
> > +struct PMContextInner<'a, T: PMOps> {
> > +    dev: &'a Device<Bound>,
> > +    /// State owned by the runtime PM registration
> > +    state: Atomic<PMContextState>,
> > +    /// Set of PM config options applied for associated device.
> > +    configs: KVec<PMConfig<T>>,
> > +    _marker: PhantomData<fn() -> T>,
> > +}
> > +
> > +/// Runtime PM context tied to a device.
> > +pub struct PMContext<'r, 'a, T: PMOps> {
> > +    inner: &'r PMContextInner<'a, T>,
> > +}
> > +
> > +impl<'r, 'a, T: PMOps> PMContext<'r, 'a, T> {
> > +    /// C runtime PM callback table generated for `T`.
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
> > +    /// Creates an `ActiveScope`.
> > +    ///
> > +    /// # Examples
> > +    ///
> > +    /// ```
> > +    /// # use kernel::prelude::*;
> > +    /// # use kernel::device::pm::*;
> > +    /// # fn example<T: PMOps>(pm: &PMContext<'_, '_, T>) -> Result {
> > +    /// let _scope = pm.get::<Autosuspend<mode::Async>>()?;
> > +    ///
> > +    /// // Access the device while holding a runtime PM usage reference.
> > +    /// # Ok(())
> > +    /// # }
> > +    /// ```
> > +    /// ```
> > +    /// # use kernel::prelude::*;
> > +    /// # use kernel::device::pm::*;
> > +    /// # fn example<T: PMOps>(pm: &PMContext<'_, '_, T>) -> Result {
> > +    /// let scope = pm.get::<Suspend<mode::Sync>>()?;
> > +    ///
> > +    /// // Access the device.
> > +    ///
> > +    /// // Release the usage reference and propagate any error
> > +    /// // returned by the synchronous suspend request.
> > +    /// scope.release()?;
> > +    /// # Ok(())
> > +    /// # }
> > +    /// ```
> > +    #[inline]
> > +    pub fn get<Op: ReleaseOp>(&self) -> Result<ActiveScope<'r, Op>> {
> > +        ActiveScope::<Op>::new(self.inner.dev)
> > +    }
> > +
> > +    /// Request the device to be resumed asynchronously
> > +    ///
> > +    /// # Examples
> > +    ///
> > +    /// ```
> > +    /// # use kernel::prelude::*;
> > +    /// # use kernel::device::pm::*;
> > +    /// # fn example<T: PMOps>(pm: &PMContext<'_, '_, T>) -> Result {
> > +    /// let _scope = pm.get_async::<Idle<mode::Async>>()?;
> > +    ///
> > +    /// // A resume has been requested, but the device may not yet
> > +    /// // be operational.
> > +    /// # Ok(())
> > +    /// # }
> > +    /// ```
> > +    #[inline]
> > +    pub fn get_async<Op: ReleaseOp>(&self) -> Result<RequestedScope<'r, Op>> {
> > +        RequestedScope::<Op>::new(self.inner.dev)
> > +    }
> > +
> > +    /// Creates a `ReferencedScope` for this device.
> > +    ///
> > +    /// # Examples
> > +    ///
> > +    /// ```
> > +    /// # use kernel::prelude::*;
> > +    /// # use kernel::device::pm::*;
> > +    /// # fn example<T: PMOps>(pm: &PMContext<'_, '_, T>) -> Result {
> > +    /// let _scope = pm.hold();
> > +    ///
> > +    /// // Hold a usage reference without requesting a resume.
> > +    /// # Ok(())
> > +    /// # }
> > +    /// ```
> > +    #[inline]
> > +    pub fn hold(&self) -> ReferencedScope<'r> {
> > +        ReferencedScope::new(self.inner.dev)
> > +    }
> > +
> > +    /// Creates a `ActiveReferencedScope` for the device.
> > +    ///
> > +    /// # Examples
> > +    ///
> > +    /// ```
> > +    /// # use kernel::prelude::*;
> > +    /// # use kernel::device::pm::*;
> > +    /// # fn example<T: PMOps>(pm: &PMContext<'_, '_, T>) -> Result {
> > +    /// if let Ok(_scope) = pm.try_hold_active() {
> > +    ///     // Access the device without having to resume it.
> > +    /// }
> > +    /// # Ok(())
> > +    /// # }
> > +    /// ```
> > +    #[inline]
> > +    pub fn try_hold_active(&self) -> Result<ActiveReferencedScope<'r>> {
> > +        ActiveReferencedScope::new(self.inner.dev)
> > +    }
> > +
> > +    /// Runs a closure while holding an `ActiveScope`.
> > +    pub fn with_get<Op: ReleaseOp, R>(&self, f: impl FnOnce() -> Result<R>) -> Result<R> {
> > +        let _scope = self.get::<Op>()?;
> > +        f()
> > +    }
> > +
> > +    /// Runs a closure while holding a `ReferencedScope`.
> > +    pub fn with_hold_active<R>(&self, f: impl FnOnce() -> Result<R>) -> Result<R> {
> > +        let _scope = self.try_hold_active()?;
> > +        f()
> > +    }
> > +
> > +    /// Temporarily disable runtime PM for a given device
> > +    ///
> > +    /// # Examples
> > +    ///
> > +    /// ```
> > +    /// # use kernel::prelude::*;
> > +    /// # use kernel::device::pm::*;
> > +    /// # fn example<T: PMOps>(pm: &PMContext<'_, '_, T>) -> Result {
> > +    /// {
> > +    ///     let _scope = pm.disable();
> > +    ///
> > +    ///     // Perform operations with runtime PM disabled.
> > +    /// }
> > +    ///
> > +    /// // Runtime PM has been re-enabled, subject to disable nesting.
> > +    /// # Ok(())
> > +    /// # }
> > +    /// ```
> > +    #[inline]
> > +    pub fn disable(&self) -> DisabledScope<'r> {
> > +        DisabledScope::new(self.inner.dev)
> > +    }
> > +
> > +    /// Runs a closure while holding a `DisabledScope`.
> > +    pub fn with_disabled<R>(&self, f: impl FnOnce() -> Result<R>) -> Result<R> {
> > +        let _scope = self.disable();
> > +        f()
> > +    }
> > +
> > +    /// Applies runtime PM configuration options.
> > +    ///
> > +    /// Options are applied in the order provided. The currently supported
> > +    /// options do not report per-option failures.
> > +    fn apply_config(dev: &Device<Bound>, opts: &[PMConfig<T>]) {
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
> > +                // The IrqSafe configuration can only be constructed for
> > +                // PM operations implementing `IrqSafePMOps`, whose safety
> > +                // requirements permit callback execution in atomic context.
> > +                PMConfig::IrqSafe(_) => unsafe {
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
> > +    fn reset_config(dev: &Device<Bound>, opts: &[PMConfig<T>]) {
> > +        // Setting PMConfig::NoCallbacks is a one-way street.
> > +        // The reference on the parent device taken by PMConfig::IrqSafe
> > +        // is dropped on unbind via `pm_runtime_reinit`
> > +        // Otherwise ...
> > +        if opts.iter().any(|opt| {
> > +            matches!(
> > +                opt,
> > +                PMConfig::AutoSuspend(_) | PMConfig::AutoSuspendDelay(_)
> > +            )
> > +        }) {
> > +            // SAFETY: `dev` remains bound and valid for this call
> > +            unsafe { bindings::__pm_runtime_use_autosuspend(dev.as_raw(), false) };
> > +        }
> > +
> > +        if opts
> > +            .iter()
> > +            .any(|opt| matches!(opt, PMConfig::IgnoreChildren(_)))
> > +        {
> > +            // SAFETY: `dev` remains bound and valid for this call
> > +            unsafe { bindings::pm_suspend_ignore_children(dev.as_raw(), false) };
> > +        }
> > +    }
> > +
> > +    /// Get a borrowed reference to PM configs associated with the PM context
> > +    #[inline]
> > +    pub fn configs(&self) -> &[PMConfig<T>] {
> > +        &self.inner.configs
> > +    }
> > +}
> > +
> > +/// Configuration knobs for runtime PM.
> > +pub enum PMConfig<T: PMOps> {
> > +    /// Ignore child devices when suspending.
> > +    IgnoreChildren(bool),
> > +    /// Disable runtime PM callbacks.
> > +    NoCallbacks,
> > +    /// Mark device as IRQ-safe for runtime PM.
> > +    /// Runtime PM callbacks run with local interrupts
> > +    /// disabled and must not sleep
> > +    IrqSafe(IrqSafe<T>),
> > +    /// Enable or disable autosuspend.
> > +    AutoSuspend(bool),
> > +    /// Set autosuspend delay (milliseconds).
> > +    AutoSuspendDelay(i32),
> > +}
> > +
> > +/// Indicates that the runtime PM callbacks implemented by `T`
> > +/// support execution with interrupts disabled.
> > +pub struct IrqSafe<T: PMOps> {
> > +    _marker: PhantomData<fn() -> T>,
> > +}
> > +
> > +impl<T: IrqSafePMOps> PMConfig<T> {
> > +    /// Allows IRQ-safe runtime PM to be enabled for devices using `T`.
> > +    pub fn irq_safe() -> Self {
> > +        Self::IrqSafe(IrqSafe {
> > +            _marker: PhantomData,
> > +        })
> > +    }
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
> > +}
> > +
> > +/// Runtime PM registration for a device.
> > +///
> > +/// A `Registration` installs the `RegistrationData` along with the runtime
> > +/// payload, used by the generated [`PMOps`] callbacks and owns
> > +/// the corresponding teardown.
> > +///
> > +/// Dropping the registration disables runtime PM, waits for in-flight runtime PM
> > +/// callbacks to complete, and then removes the stored registration data.
> > +///
> > +/// Safety:
> > +///
> > +/// The underlying runtime PM infrastructure provides no means
> > +/// of establishing exclusive ownership of the device's runtime PM
> > +/// lifecycle. The abstraction therefore relies on runtime PM remaining
> > +/// disabled until activation and on external users preserving the
> > +/// enable/disable balance maintained by the registration.
> > +///
> > +/// Callback invocations bypassing the runtime PM core are expected to
> > +/// respect the lifetime of the registration data.
> > +#[pin_data(PinnedDrop)]
> > +pub struct Registration<'a, T>
> > +where
> > +    T: PMOps,
> > +{
> > +    #[pin]
> > +    inner: PMContextInner<'a, T>,
> > +    #[pin]
> > +    data: RegistrationData<'a, T>,
> > +    #[pin]
> > +    _pin: PhantomPinned,
> > +}
> > +
> > +impl<'a, T: PMOps> Registration<'a, T> {
> > +    /// Creates a runtime PM registration for `dev`.
> > +    ///
> > +    /// The provided configuration is stored in the associated
> > +    /// [`PMContext`]. The `initial_payload` is expected to reflect current
> > +    /// power state of the device.
> > +    ///
> > +    /// The device must use the callback represented by `ops`, generated
> > +    /// for the same bus adapter and driver pair `(D, T)`.
> > +    ///
> > +    /// # Safety
> > +    ///
> > +    /// The caller must ensure that the returned registration
> > +    /// is dropped before the end of `'a` and before the device
> > +    /// is unbound from its driver.
> > +    /// The returned [`Registration`] object cannot be mem::forgotten,
> > +    /// or it's [`Drop`] implementation cannot be skipped in any way.
> > +    pub unsafe fn new<E>(
> > +        dev: &'a crate::platform::Device<Core<'_>>,
> > +        ops: &'static Ops<T>,
> > +        configs: Option<KVec<PMConfig<T>>>,
> > +        data: impl PinInit<<T as PMOps>::RegistrationData<'a>, E> + 'a,
> > +        initial_payload: RuntimeStatePayload<T::ActivePayload<'a>, T::SuspendedPayload<'a>>,
> > +    ) -> impl PinInit<Self, Error> + 'a
> > +    where
> > +        T: PMOps<DeviceType = crate::platform::Device<Bound>>,
> > +        Error: From<E>,
> > +    {
> > +        let dev: &'a Device<Bound> = dev.as_ref();
> > +
> > +        try_pin_init!(Self {
> > +            _: {
> > +                // SAFETY: For the duration of this call, `dev` is a valid `Device<Core>`,
> > +                // and so is its raw `struct device` pointer.
> > +                let pm =  unsafe { (*(*dev.as_raw()).driver).pm };
> > +                if  pm != ops.as_raw() && (cfg!(CONFIG_PM) || !pm.is_null()) {
> > +                    return Err(EINVAL);
> > +                }
> > +                // SAFETY: Construction has exclusive access to this slot.
> > +                if !unsafe {
> > +                     (*(*dev.as_raw()).p).rust.pm_registration_data
> > +                }.is_null() {
> > +                    return Err(EBUSY);
> > +                }
> > +                if !cfg!(CONFIG_PM)
> > +                    && matches!(&initial_payload, RuntimeStatePayload::Suspended(_))
> > +                {
> > +                    return Err(EINVAL);
> > +                }
> > +            },
> > +            inner: {
> > +                PMContextInner {
> > +                    dev,
> > +                    state: Atomic::new(PMContextState::Inactive),
> > +                    configs: configs.unwrap_or_default(),
> > +                    _marker: PhantomData,
> > +                }
> > +             },
> > +            data <- try_pin_init!(RegistrationData {
> > +                 data <- data,
> > +                 payload: Payload {
> > +                     in_flight: AtomicFlag::new(false),
> > +                     inner: UnsafeCell::new(ManuallyDrop::new(initial_payload))
> > +                 },
> > +             }? E),
> > +             _: {
> > +                 let ptr: NonNull<RegistrationData<'a, T>> =
> > +                     NonNull::from(data.as_ref().get_ref());
> > +                 // SAFETY:
> > +                 // The `Registration` is not done yet, and neither is
> > +                 // the runtime pm being enabled - as such, there is no
> > +                 // concurrency here
> > +                 unsafe {
> > +                     (*(*dev.as_raw()).p).rust.pm_registration_data =
> > +                         ptr.cast::<core::ffi::c_void>().as_ptr();
> > +                 };
> > +
> > +             },
> > +             _pin: PhantomPinned,
> > +
> > +        })
> > +    }
> > +    /// Returns the active runtime PM context associated with this registration.
> > +    #[inline]
> > +    pub fn get_ctx(&self) -> Result<PMContext<'_, 'a, T>> {
> > +        if self.inner.state.load(ordering::Acquire) != PMContextState::Active {
> > +            return Err(EAGAIN);
> > +        }
> > +        Ok(PMContext { inner: &self.inner })
> > +    }
> > +
> > +    /// Activates runtime PM for the registered device.
> > +    ///
> > +    /// Ensures that the runtime PM enable operation is performed at most
> > +    /// once over the lifetime of the registration, including concurrent
> > +    /// invocations of this method.
> > +    pub fn activate(&self) -> Result {
> > +        self.inner
> > +            .state
> > +            .cmpxchg(
> > +                PMContextState::Inactive,
> > +                PMContextState::Activating,
> > +                ordering::Full,
> > +            )
> > +            .map(|_| ())
> > +            .map_err(|_| EINVAL)?;
> > +
> > +        let guard = self.data.payload.acquire().inspect_err(|_| {
> > +            self.inner
> > +                .state
> > +                .store(PMContextState::Inactive, ordering::Release);
> > +        })?;
> > +
> > +        PMContext::<T>::apply_config(self.inner.dev, &self.inner.configs);
> > +
> > +        // SAFETY: The payload was initialized by Registration::new. The successful
> > +        // Inactive -> Activating transition excludes another activate() call, and runtime
> > +        // PM remains disabled until runtime_enable() below so no callback can
> > +        // move the payload while it is borrowed here.
> > +        // This also assumes that the runtime PM is not controlled outside of
> > +        // the Registration.
> > +        match unsafe { &**self.data.payload.inner.get() } {
> > +            RuntimeStatePayload::Active(_) => Request::mark_active(self.inner.dev),
> > +            RuntimeStatePayload::Suspended(_) => Request::mark_suspended(self.inner.dev),
> > +        }
> > +        .inspect_err(|_| {
> > +            PMContext::<T>::reset_config(self.inner.dev, &self.inner.configs);
> > +            self.inner
> > +                .state
> > +                .store(PMContextState::Inactive, ordering::Release);
> > +        })?;
> > +        drop(guard);
> > +
> > +        Request::runtime_enable(self.inner.dev);
> > +        self.inner
> > +            .state
> > +            .store(PMContextState::Active, ordering::Release);
> > +        Ok(())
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
> > +        if self.inner.state.load(ordering::Relaxed) == PMContextState::Active {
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
> > 2.43.0
> >
> 
